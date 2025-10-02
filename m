From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saga: fix darwin build
Date: Thu, 02 Oct 2025 21:32:22 +0000
Message-ID: <448081.patch.b50862fe8da5@nixpkgs.nixlore.dev>
In-Reply-To: <448081@nixpkgs.nixlore.dev>
References: <448081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448081/commits/b50862fe8da5c254d84ebaa54e316fd3482e207d
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saga/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sa/saga/package.nix b/pkgs/by-name/sa/saga/package.nix
index 4cea74a97fa2..8b02cd52a896 100644
--- a/pkgs/by-name/sa/saga/package.nix
+++ b/pkgs/by-name/sa/saga/package.nix
@@ -5,6 +5,7 @@
   # native
   cmake,
   desktopToDarwinBundle,
+  dos2unix,
   pkg-config,
   wrapGAppsHook3,
   # not native
@@ -42,8 +43,13 @@ stdenv.mkDerivation rec {
 
   sourceRoot = "saga-${version}/saga-gis";
 
+  postPatch = ''
+    dos2unix src/saga_core/saga_gui/res/org.saga_gis.saga_gui.desktop
+  '';
+
   nativeBuildInputs = [
     cmake
+    dos2unix
     wrapGAppsHook3
     pkg-config
   ]
