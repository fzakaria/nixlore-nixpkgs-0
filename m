From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmidinet: 0.9.4 -> 1.0.1
Date: Sun, 26 Oct 2025 02:35:54 +0000
Message-ID: <455697.patch.e5a05993d58b@nixpkgs.nixlore.dev>
In-Reply-To: <455697@nixpkgs.nixlore.dev>
References: <455697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455697/commits/e5a05993d58bf02e4026151c0d10f49473f4182d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmidinet/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/qm/qmidinet/package.nix b/pkgs/by-name/qm/qmidinet/package.nix
index ba981125e1ac..31e537b371ed 100644
--- a/pkgs/by-name/qm/qmidinet/package.nix
+++ b/pkgs/by-name/qm/qmidinet/package.nix
@@ -2,33 +2,35 @@
   stdenv,
   lib,
   fetchurl,
+  cmake,
   pkg-config,
   alsa-lib,
   libjack2,
-  libsForQt5,
+  qt6,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.9.4";
+  version = "1.0.1";
   pname = "qmidinet";
 
   src = fetchurl {
     url = "mirror://sourceforge/qmidinet/qmidinet-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-7Ui4kUgYgpPVAaaINrd6WGZoYon5UuHszGVaHafb/p0=";
+    hash = "sha256-9V1KXK6LAYxM+kei14pof93hZQUDs7/ywRaSz6pwyyk=";
   };
 
   hardeningDisable = [ "format" ];
 
   buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qttools
+    qt6.qtbase
+    qt6.qttools
     alsa-lib
     libjack2
   ];
 
   nativeBuildInputs = [
+    cmake
     pkg-config
-    libsForQt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
 
   meta = {
