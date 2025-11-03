From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mtpaint: modernize
Date: Mon, 03 Nov 2025 16:42:03 +0000
Message-ID: <458153.patch.22f1a366c631@nixpkgs.nixlore.dev>
In-Reply-To: <458153@nixpkgs.nixlore.dev>
References: <458153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458153/commits/22f1a366c63110c8afdd8a2b923ebcc8c6ecff45
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/mt/mtpaint/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mt/mtpaint/package.nix b/pkgs/by-name/mt/mtpaint/package.nix
index e1b3eb7323a3..8bddf23e71db 100644
--- a/pkgs/by-name/mt/mtpaint/package.nix
+++ b/pkgs/by-name/mt/mtpaint/package.nix
@@ -12,6 +12,7 @@
   libtiff,
   openjpeg,
   gifsicle,
+  gettext,
 }:
 
 stdenv.mkDerivation {
@@ -25,7 +26,14 @@ stdenv.mkDerivation {
     hash = "sha256-W/MQZ1WqoVMzyEd60rbvA8yieesDc/xfKqbYGZumi2U=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+  ];
+
   buildInputs = [
     freetype
     giflib
