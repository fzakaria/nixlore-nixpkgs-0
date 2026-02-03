From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desync: enable tests (take 2)
Date: Tue, 03 Feb 2026 23:07:09 +0000
Message-ID: <486742.patch.21bd9e9160a8@nixpkgs.nixlore.dev>
In-Reply-To: <486742@nixpkgs.nixlore.dev>
References: <486742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486742/commits/21bd9e9160a8fb794a9700a7ea58ae937500903f
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out more tests fail on ZFS.
---
 pkgs/by-name/de/desync/package.nix | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/desync/package.nix b/pkgs/by-name/de/desync/package.nix
index 34484e7cbd07..d78bcd30676c 100644
--- a/pkgs/by-name/de/desync/package.nix
+++ b/pkgs/by-name/de/desync/package.nix
@@ -21,8 +21,29 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  # nix builder doesn't have access to test data; tests fail for reasons unrelated to binary being bad.
-  doCheck = false;
+  # required for TestHTTPHandlerReadWrite and other tests
+  __darwinAllowLocalNetworking = true;
+
+  checkFlags =
+    let
+      skippedTests = [
+        "TestExtract" # block cloning fails on ZFS
+        "TestExtractCommand/extract_while_regenerating_the_corrupted_seed" # block cloning fails on ZFS
+        "TestExtractCommand/extract_with_seed_directory" # block cloning fails on ZFS
+        "TestExtractCommand/extract_with_single_seed" # block cloning fails on ZFS
+        "TestExtractCommand/extract_with_single_seed,_explicit_data_directory_and_unexpected_seed_options" # block cloning fails on ZFS
+        "TestExtractCommand/extract_with_single_seed_and_explicit_data_directory" # block cloning fails on ZFS
+        "TestExtractWithNonStaticSeeds" # block cloning fails on ZFS
+        "TestMountIndex" # FUSE does not work in sandbox
+        "TestSeed/extract_repetitive_file" # block cloning fails on ZFS
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # sendfile is not permitted in Darwin sandbox
+        "TestS3StoreGetChunk/fail"
+        "TestS3StoreGetChunk/recover"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd desync \
