From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] restish: migrate to writableTmpDirAsHomeHook
Date: Wed, 10 Jun 2026 16:58:13 +0000
Message-ID: <530428.patch.d02f15c65a0f@nixpkgs.nixlore.dev>
In-Reply-To: <530428@nixpkgs.nixlore.dev>
References: <530428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530428/commits/d02f15c65a0fd2c08e2817514f585e9ddc6a26b8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restish/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/restish/package.nix b/pkgs/by-name/re/restish/package.nix
index b346745d69d0..e414005d21d6 100644
--- a/pkgs/by-name/re/restish/package.nix
+++ b/pkgs/by-name/re/restish/package.nix
@@ -9,6 +9,7 @@
   libxinerama,
   libxrandr,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -32,7 +33,10 @@ buildGoModule (finalAttrs: {
     libxrandr
   ];
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
   ldflags = [
     "-s"
@@ -45,10 +49,6 @@ buildGoModule (finalAttrs: {
     "-skip=TestAPISyncDiscoveryDoesNotSendAuthToCrossOriginLinkSpec|TestVersion$|TestVersionCommand"
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   doInstallCheck = true;
 
   meta = {
