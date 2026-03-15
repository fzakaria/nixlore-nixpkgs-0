From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] powerline: use installFonts hook
Date: Sun, 15 Mar 2026 11:02:25 +0000
Message-ID: <500040.patch.a3d0205f3944@nixpkgs.nixlore.dev>
In-Reply-To: <500040@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040/commits/a3d0205f3944bec6b4f5748f1fa5d3d83a0181b1
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/powerline/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/powerline/default.nix b/pkgs/development/python-modules/powerline/default.nix
index 794bc93486f6..1e4f881453a9 100644
--- a/pkgs/development/python-modules/powerline/default.nix
+++ b/pkgs/development/python-modules/powerline/default.nix
@@ -9,6 +9,7 @@
   pyuv,
   i3ipc,
   stdenv,
+  installFonts,
 }:
 
 # TODO: bzr support is missing because nixpkgs switched to `breezy`
@@ -37,12 +38,13 @@ buildPythonPackage rec {
   # tests are travis-specific
   doCheck = false;
 
+  nativeBuildInputs = [
+    installFonts
+  ];
+
   postInstall = ''
-    install -dm755 "$out/share/fonts/OTF/"
     install -dm755 "$out/etc/fonts/conf.d"
-    install -m644 "font/PowerlineSymbols.otf" "$out/share/fonts/OTF/PowerlineSymbols.otf"
     install -m644 "font/10-powerline-symbols.conf" "$out/etc/fonts/conf.d/10-powerline-symbols.conf"
-
     install -dm755 "$out/share/fish/vendor_functions.d"
     install -m644 "powerline/bindings/fish/powerline-setup.fish" "$out/share/fish/vendor_functions.d/powerline-setup.fish"
 
