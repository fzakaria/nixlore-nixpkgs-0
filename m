From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desync: 1.0.3 -> 1.0.4
Date: Tue, 04 Aug 2026 16:36:53 +0000
Message-ID: <549204.patch.cf829578184c@nixpkgs.nixlore.dev>
In-Reply-To: <549204@nixpkgs.nixlore.dev>
References: <549204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549204/commits/cf829578184cf72e6af45a1d98f9f37c339c8672
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desync/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/desync/package.nix b/pkgs/by-name/de/desync/package.nix
index 9d3f3dfaec1f..e0345e12176d 100644
--- a/pkgs/by-name/de/desync/package.nix
+++ b/pkgs/by-name/de/desync/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "desync";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "folbricht";
     repo = "desync";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rdwUoTwN/fG4fsOY4mCcg0bzWMErFaxBe72RtmHohdA=";
+    hash = "sha256-/ojucBo+UOr5WFahVMSz7xJ84dzenwuotZk+5QqODls=";
   };
 
-  vendorHash = "sha256-unwaA+WNyaJbNrOFvjXeMI2YbNTpGBrjwBGXhvOfj0M=";
+  vendorHash = "sha256-PU2EbYei6X/fmA/POaFI6flAZYb2WcBA10E9+rS651U=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -34,13 +34,17 @@ buildGoModule (finalAttrs: {
         "TestExtractCommand/extract_with_single_seed,_explicit_data_directory_and_unexpected_seed_options" # block cloning fails on ZFS
         "TestExtractCommand/extract_with_single_seed_and_explicit_data_directory" # block cloning fails on ZFS
         "TestExtractWithNonStaticSeeds" # block cloning fails on ZFS
+        "TestLocalFSDirSetgidWhilePopulated" # cannot setgid in /tmp
         "TestMountIndex" # FUSE does not work in sandbox
         "TestSeed/extract_repetitive_file" # block cloning fails on ZFS
+        "TestTar" # xattr.list: operation not supported
+        "TestUnTarDirMTime" # xattr.list: operation not supported
+        "TestUnTarIntoReadOnlyDir" # xattr.list: operation not supported
+        "TestUnTarNoSamePermissionsOverReadOnlyTree" # xattr.list: operation not supported
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        # sendfile is not permitted in Darwin sandbox
-        "TestS3StoreGetChunk/fail"
-        "TestS3StoreGetChunk/recover"
+        "TestS3StoreGetChunk/fail" # sendfile is not permitted in Darwin sandbox
+        "TestS3StoreGetChunk/recover" # sendfile is not permitted in Darwin sandbox
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
