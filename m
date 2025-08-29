From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtm: drop
Date: Fri, 29 Aug 2025 23:46:09 +0000
Message-ID: <438435.patch.52c5973d2bcb@nixpkgs.nixlore.dev>
In-Reply-To: <438435@nixpkgs.nixlore.dev>
References: <438435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438435/commits/52c5973d2bcb6cc00d29009cba2602052db03db4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream site is no longer available, and there is no valid upstream source.
---
 pkgs/by-name/vt/vtm/package.nix | 31 -------------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/vt/vtm/package.nix

diff --git a/pkgs/by-name/vt/vtm/package.nix b/pkgs/by-name/vt/vtm/package.nix
deleted file mode 100644
index e4d46372b5e8..000000000000
--- a/pkgs/by-name/vt/vtm/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vtm";
-  version = "0.9.99.61";
-
-  src = fetchFromGitHub {
-    owner = "netxs-group";
-    repo = "vtm";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-IlJbJw2c2Zgl+W5Jh01Iga8duiLgl/GurT620IhPh68=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  meta = {
-    description = "Terminal multiplexer with window manager and session sharing";
-    homepage = "https://vtm.netxs.online/";
-    license = lib.licenses.mit;
-    mainProgram = "vtm";
-    maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 58e7cf890438..c8faf64c94de 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2409,6 +2409,7 @@ mapAliases {
   vtk_9 = lib.warnOnInstantiate "'vtk_9' has been renamed to 'vtk_9_5'" vtk_9_5; # Added 2025-07-18
   vtk_9_egl = lib.warnOnInstantiate "'vtk_9_5' now build with egl support by default, so `vtk_9_egl` is deprecated, consider using 'vtk_9_5' instead." vtk_9_5; # Added 2025-07-18
   vtk_9_withQt5 = throw "'vtk_9_withQt5' has been removed, Consider using 'vtkWithQt5' instead." vtkWithQt5; # Added 2025-07-18
+  vtm = throw "'vtm' has been removed due to lack of upstream maintenance"; # Added 2025-08-29
   vuze = throw "'vuze' was removed because it is unmaintained upstream and insecure (CVE-2018-13417). BiglyBT is a maintained fork."; # Added 2024-11-22
   vwm = throw "'vwm' was removed as it is broken and not maintained upstream"; # Added 2025-05-17
 
