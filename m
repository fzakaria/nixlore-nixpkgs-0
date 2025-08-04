From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightdm-slick-greeter: 2.2.1 -> 2.2.2
Date: Mon, 04 Aug 2025 14:34:09 +0000
Message-ID: <430951.patch.cb73ee25911d@nixpkgs.nixlore.dev>
In-Reply-To: <430951@nixpkgs.nixlore.dev>
References: <430951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430951/commits/cb73ee25911d8d5ad7c0359501d8bc4f442a650a
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/slick-greeter/compare/2.2.1...2.2.2
---
 pkgs/by-name/li/lightdm-slick-greeter/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/lightdm-slick-greeter/package.nix b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
index 38a775254e5a..ca9bc2a58e27 100644
--- a/pkgs/by-name/li/lightdm-slick-greeter/package.nix
+++ b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lightdm-slick-greeter";
-  version = "2.2.1";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "slick-greeter";
     rev = version;
-    hash = "sha256-AErY8Gy1AkYY/vpXoSE8zhyJd/nboMw+9BO3j6N7CNc=";
+    hash = "sha256-32H2Q/JdT5v0xrdsZfSJobJ4Dxx63LPgbiB9OKIyc1U=";
   };
 
   nativeBuildInputs = [
@@ -69,10 +69,6 @@ stdenv.mkDerivation rec {
     substituteInPlace data/x.dm.slick-greeter.gschema.xml \
       --replace-fail "/usr/share/onboard" "/run/current-system/sw/share/onboard"
 
-    # This image is really just a fallback.
-    substituteInPlace src/user-prompt-box.vala \
-      --replace-fail "/usr/share/cinnamon/faces/" "/run/current-system/sw/share/cinnamon/faces/"
-
     patchShebangs files/usr/bin/*
   '';
 
