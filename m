From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "desync: enable tests"
Date: Thu, 11 Dec 2025 14:07:00 +0000
Message-ID: <469904.patch.9d1558ba960e@nixpkgs.nixlore.dev>
In-Reply-To: <469904@nixpkgs.nixlore.dev>
References: <469904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469904/commits/9d1558ba960e40e53b7015393b672ddabff12a57
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 600c38c8b2d55a17ba771a255f570d0ba57c91d9.
---
 pkgs/by-name/de/desync/package.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/de/desync/package.nix b/pkgs/by-name/de/desync/package.nix
index 4774a38a0fff..66ada1106567 100644
--- a/pkgs/by-name/de/desync/package.nix
+++ b/pkgs/by-name/de/desync/package.nix
@@ -21,21 +21,8 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  # required for TestHTTPHandlerReadWrite and other tests
-  __darwinAllowLocalNetworking = true;
-
-  checkFlags =
-    let
-      skippedTests = [
-        "TestMountIndex" # FUSE does not work in sandbox
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        # sendfile is not permitted in Darwin sandbox
-        "TestS3StoreGetChunk/fail"
-        "TestS3StoreGetChunk/recover"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+  # nix builder doesn't have access to test data; tests fail for reasons unrelated to binary being bad.
+  doCheck = false;
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd desync \
