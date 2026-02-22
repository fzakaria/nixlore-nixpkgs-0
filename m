From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] splayer: 3.0.0-beta.5 -> 3.0.0-beta.6
Date: Sun, 22 Feb 2026 03:18:36 +0000
Message-ID: <492927.patch.5069941323c7@nixpkgs.nixlore.dev>
In-Reply-To: <492927@nixpkgs.nixlore.dev>
References: <492927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492927/commits/5069941323c7d8c874d24026db8670371aa31cb5
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ccf65fa2c6f01bca8007b7bb4d04b914c09ddf5b)
---
 pkgs/by-name/sp/splayer/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sp/splayer/package.nix b/pkgs/by-name/sp/splayer/package.nix
index 229374f9dbce..643525101a53 100644
--- a/pkgs/by-name/sp/splayer/package.nix
+++ b/pkgs/by-name/sp/splayer/package.nix
@@ -12,34 +12,34 @@
   makeDesktopItem,
   nix-update-script,
 }:
-stdenv.mkDerivation (final: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "splayer";
-  version = "3.0.0-beta.5";
+  version = "3.0.0-beta.6";
 
   src = fetchFromGitHub {
     owner = "imsyy";
     repo = "SPlayer";
-    tag = "v${final.version}";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = false;
-    hash = "sha256-glYq0rHEV2xWoKznpMIU6klUxk1lXYOq4TBRuyTQgOM=";
+    hash = "sha256-7guh5KJ9RbYCiifH0ERXbIXxoJDxanUAHAf/zux7yU4=";
   };
 
   pnpm = pnpm_10;
 
   pnpmDeps = fetchPnpmDeps {
-    inherit (final)
+    inherit (finalAttrs)
       pname
       version
       src
       pnpm
       ;
     fetcherVersion = 2;
-    hash = "sha256-ZyQcuZYwfc0a5PgfYgvp2GdfV3cBf5sb8oxJtI4+kp4=";
+    hash = "sha256-3t9Qx+1OQwqVvzgYssP8azGG/PNSJkrG614wQh0W4WQ=";
   };
 
   nativeBuildInputs = [
     pnpmConfigHook
-    final.pnpm
+    finalAttrs.pnpm
     nodejs
     makeWrapper
     copyDesktopItems
