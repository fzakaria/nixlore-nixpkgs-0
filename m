From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.powerline: use installFonts hook
Date: Sun, 13 Sep 2026 03:49:10 +0000
Message-ID: <562765.patch.45d48aad8b60@nixpkgs.nixlore.dev>
In-Reply-To: <562765@nixpkgs.nixlore.dev>
References: <562765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562765/commits/45d48aad8b601d3addaffcbf1285cae9cc69dda8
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
 
