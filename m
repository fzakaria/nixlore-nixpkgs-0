From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garble: 0.14.1 -> 0.14.2
Date: Fri, 25 Jul 2025 12:46:03 +0000
Message-ID: <428307.patch.6322e87306a1@nixpkgs.nixlore.dev>
In-Reply-To: <428307@nixpkgs.nixlore.dev>
References: <428307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428307/commits/6322e87306a1f0be81c2d872afd4d21ffc342829
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garble/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ga/garble/package.nix b/pkgs/by-name/ga/garble/package.nix
index 8de2cd9545bb..36210498e635 100644
--- a/pkgs/by-name/ga/garble/package.nix
+++ b/pkgs/by-name/ga/garble/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "garble";
-  version = "0.14.1";
+  version = "0.14.2";
 
   src = fetchFromGitHub {
     owner = "burrowers";
     repo = "garble";
     tag = "v${version}";
-    hash = "sha256-zS/K2kOpWhJmr0NuWSjEjNXV8ILt81yLIQWSPDuMwt8=";
+    hash = "sha256-NpVhfLSsBMJbAZNVE/dct4+GwlXoA1DGovvzn3tNPc4=";
   };
 
   __darwinAllowLocalNetworking = true;
@@ -32,12 +32,18 @@ buildGoModule rec {
     })
   ];
 
-  checkFlags = [
-    "-skip"
-    "TestScript/gogarble"
-  ];
+  checkFlags =
+    let
+      skippedTests = [
+        "TestScript/gogarble"
+        # Need another version of go
+        "TestScript/gotoolchain"
+      ]
+      ++ lib.optional (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isx86_64) "TestScript/atomic";
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
-  vendorHash = "sha256-xxG1aQrALVuJ7oVn+Z+sH655eFQ7rcYFmymGCUZD1uU=";
+  vendorHash = "sha256-jo7HRqGplrIAimkPb+3psw37kyqnuWOewELyQqCIWSU=";
 
   # Used for some of the tests.
   nativeCheckInputs = [
