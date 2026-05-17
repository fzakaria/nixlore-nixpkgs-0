From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicadAddons.kikit, kicadAddons.kikit-library: fix unreproducability
Date: Sun, 17 May 2026 16:54:02 +0000
Message-ID: <521300.patch.7d500eae4636@nixpkgs.nixlore.dev>
In-Reply-To: <521300@nixpkgs.nixlore.dev>
References: <521300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521300/commits/7d500eae46368cf1497ec145945c250852ab769f
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/addons/kikit.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ki/kicad/addons/kikit.nix b/pkgs/by-name/ki/kicad/addons/kikit.nix
index 9dbf40c26f5b..5fdf94c3e8f8 100644
--- a/pkgs/by-name/ki/kicad/addons/kikit.nix
+++ b/pkgs/by-name/ki/kicad/addons/kikit.nix
@@ -7,6 +7,7 @@
   python3,
   addonName,
   addonPath,
+  strip-nondeterminism,
 }:
 let
   # This python is only used when building the package, it's not the python
@@ -38,12 +39,14 @@ stdenv.mkDerivation {
     python
     bc
     zip
+    strip-nondeterminism
   ];
   propagatedBuildInputs = [ kikit-module ];
 
   buildPhase = ''
     patchShebangs scripts/setJson.py
     make ${targetSpec.makeTarget}
+    strip-nondeterminism --type zip build/${targetSpec.resultZip}
   '';
 
   installPhase = ''
