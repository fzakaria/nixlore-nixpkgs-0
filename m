From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/31] alice-tools: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:22:41 +0000
Message-ID: <516135.patch.f59cf0d8cf37@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/f59cf0d8cf374d3d70f0fd088e296b7fff073aa9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alice-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alice-tools/package.nix b/pkgs/by-name/al/alice-tools/package.nix
index fde4fed78d90..65aaf8552f88 100644
--- a/pkgs/by-name/al/alice-tools/package.nix
+++ b/pkgs/by-name/al/alice-tools/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = lib.optionalString (withGUI && withQt6) ''
     # Use Meson's Qt6 module
     substituteInPlace src/meson.build \
-      --replace qt5 qt6
+      --replace-fail qt5 qt6
 
     # For some reason Meson uses QMake instead of pkg-config detection method for Qt6 on Darwin, which gives wrong search paths for tools
     export PATH=${qt.qtbase.dev}/libexec:$PATH
