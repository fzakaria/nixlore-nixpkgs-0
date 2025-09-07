From: "C4 Patino" <c4patino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fsuae-launcher: 3.1.70 -> 3.2.20
Date: Sun, 07 Sep 2025 16:57:40 +0000
Message-ID: <440992.patch.0a5b320b668b@nixpkgs.nixlore.dev>
In-Reply-To: <440992@nixpkgs.nixlore.dev>
References: <440992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440992/commits/0a5b320b668b08ed5088bbfd83c55683b5656134
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsuae-launcher/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fs/fsuae-launcher/package.nix b/pkgs/by-name/fs/fsuae-launcher/package.nix
index 6107c9f461d4..f2f2545dcf82 100644
--- a/pkgs/by-name/fs/fsuae-launcher/package.nix
+++ b/pkgs/by-name/fs/fsuae-launcher/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchurl,
+  fetchFromGitHub,
   fsuae,
   gettext,
   python3Packages,
@@ -11,11 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fs-uae-launcher";
-  version = "3.1.70";
+  version = "3.2.20";
 
-  src = fetchurl {
-    url = "https://fs-uae.net/files/FS-UAE-Launcher/Stable/${finalAttrs.version}/fs-uae-launcher-${finalAttrs.version}.tar.xz";
-    hash = "sha256-yvJ8sa44V13SEUJ6C9SgS+N2ZFH5+20TTL2ICY9A36c=";
+  src = fetchFromGitHub {
+    owner = "FrodeSolheim";
+    repo = "fs-uae-launcher";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-JuCwcVKuc0EzsKQiPXobH9tiIWEFD3tjcXneRXzjsH0=";
   };
 
   nativeBuildInputs = [
