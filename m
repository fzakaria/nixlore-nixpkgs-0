From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] ttf_bitstream_vera: rename to ttf-bitstream-vera
Date: Tue, 29 Sep 2026 09:36:22 +0000
Message-ID: <568192.patch.44e253feb25c@nixpkgs.nixlore.dev>
In-Reply-To: <568192@nixpkgs.nixlore.dev>
References: <568192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568192/commits/44e253feb25c5b4dd4e4b9d504471d5eae19d06c
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/setbfree/package.nix          |  6 ++---
 .../by-name/tt/ttf-bitstream-vera/package.nix | 25 +++++++++++++++++++
 .../by-name/tt/ttf_bitstream_vera/package.nix | 25 -------------------
 pkgs/by-name/xq/xquartz/package.nix           |  4 +--
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 31 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/tt/ttf-bitstream-vera/package.nix
 delete mode 100644 pkgs/by-name/tt/ttf_bitstream_vera/package.nix

diff --git a/pkgs/by-name/se/setbfree/package.nix b/pkgs/by-name/se/setbfree/package.nix
index 97f862d21427..bd2d03943e5a 100644
--- a/pkgs/by-name/se/setbfree/package.nix
+++ b/pkgs/by-name/se/setbfree/package.nix
@@ -11,7 +11,7 @@
   libGLU,
   libGL,
   pkg-config,
-  ttf_bitstream_vera,
+  ttf-bitstream-vera,
   nix-update-script,
 }:
 let
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
   postPatch = ''
     substituteInPlace common.mak \
       --replace /usr/local "$out" \
-      --replace /usr/share/fonts/truetype/ttf-bitstream-vera "${ttf_bitstream_vera}/share/fonts/truetype"
+      --replace /usr/share/fonts/truetype/ttf-bitstream-vera "${ttf-bitstream-vera}/share/fonts/truetype"
   '';
 
   nativeBuildInputs = [ pkg-config ];
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     lv2
     libGLU
     libGL
-    ttf_bitstream_vera
+    ttf-bitstream-vera
   ];
 
   doInstallCheck = true;
diff --git a/pkgs/by-name/tt/ttf-bitstream-vera/package.nix b/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
new file mode 100644
index 000000000000..081251d26201
--- /dev/null
+++ b/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "ttf-bitstream-vera";
+  version = "1.10";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/ttf-bitstream-vera/${lib.versions.majorMinor version}/ttf-bitstream-vera-${version}.tar.bz2";
+    hash = "sha256-21sn33u7MYA269t1rNPpjxvW62YI+3CmfUeM0kPReNw=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -m444 -Dt $out/share/fonts/truetype *.ttf
+
+    runHook postInstall
+  '';
+
+  meta.license = lib.licenses.bitstreamVera;
+}
diff --git a/pkgs/by-name/tt/ttf_bitstream_vera/package.nix b/pkgs/by-name/tt/ttf_bitstream_vera/package.nix
deleted file mode 100644
index 081251d26201..000000000000
--- a/pkgs/by-name/tt/ttf_bitstream_vera/package.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "ttf-bitstream-vera";
-  version = "1.10";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/ttf-bitstream-vera/${lib.versions.majorMinor version}/ttf-bitstream-vera-${version}.tar.bz2";
-    hash = "sha256-21sn33u7MYA269t1rNPpjxvW62YI+3CmfUeM0kPReNw=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -m444 -Dt $out/share/fonts/truetype *.ttf
-
-    runHook postInstall
-  '';
-
-  meta.license = lib.licenses.bitstreamVera;
-}
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 008e213e97e4..032735c23482 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -68,7 +68,7 @@
   fontconfig,
   xlsfonts,
   xfontsel,
-  ttf_bitstream_vera,
+  ttf-bitstream-vera,
   freefont_ttf,
   liberation_ttf,
   shell ? "${bashInteractive}/bin/bash",
@@ -132,7 +132,7 @@ let
     sudo launchctl load -w /Library/LaunchDaemons/$daemonName
   '';
   fontDirs = [
-    ttf_bitstream_vera
+    ttf-bitstream-vera
     freefont_ttf
     liberation_ttf
     font-misc-misc
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d37d58656ef..82f12b44ad04 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2632,6 +2632,7 @@ mapAliases {
   trilium-next-server = trilium-server; # Added 2025-08-30
   trojita = throw "'trojita' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
   trust-dns = throw "'trust-dns' has been renamed to/replaced by 'hickory-dns'"; # Converted to throw 2025-10-27
+  ttf_bitstream_vera = throw "'ttf_bitstream_vera' has been renamed to 'ttf-bitstream-vera'"; # Added 2026-09-29
   tvbrowser-bin = throw "'tvbrowser-bin' has been renamed to/replaced by 'tvbrowser'"; # Converted to throw 2025-10-27
   twitterBootstrap = warnAlias "'twitterBootstrap' has been renamed to 'twitter-bootstrap'"; # Added 2026-02-12
   typescript-go = throw "'typescript-go' has been renamed to/replaced by 'typescript'"; # Added 2026-09-08
