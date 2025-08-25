From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gr-framework: drop
Date: Mon, 25 Aug 2025 01:43:58 +0000
Message-ID: <436630.patch.656aa1633312@nixpkgs.nixlore.dev>
In-Reply-To: <436630@nixpkgs.nixlore.dev>
References: <436630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436630/commits/656aa1633312f642d817082fd24bf2c4a33bef4c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The software build has failed. It has no maintainer, and the library is not used by any other packages. Since it is difficult to maintain, it should be removed.
---
 pkgs/by-name/gr/gr-framework/package.nix | 68 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/gr/gr-framework/package.nix

diff --git a/pkgs/by-name/gr/gr-framework/package.nix b/pkgs/by-name/gr/gr-framework/package.nix
deleted file mode 100644
index 86f7c5e9ea79..000000000000
--- a/pkgs/by-name/gr/gr-framework/package.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-
-  cmake,
-  ninja,
-  qt6,
-
-  cairo,
-  ffmpeg,
-  ghostscript,
-  glfw,
-  libtiff,
-  qhull,
-  xercesc,
-  xorg,
-  zeromq,
-
-  nix-update-script,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gr-framework";
-  version = "0.73.10";
-
-  src = fetchFromGitHub {
-    owner = "sciapp";
-    repo = "gr";
-    rev = "v${version}";
-    hash = "sha256-vCcXWgoaWcaNRgIk9CrXp8eTII/CBOHR1iDncC/Cd4k=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    cairo
-    ffmpeg
-    ghostscript
-    glfw
-    libtiff
-    qhull
-    qt6.qtbase
-    xercesc
-    xorg.libX11
-    xorg.libXft
-    xorg.libXt
-    zeromq
-  ];
-
-  preConfigure = ''
-    echo ${version} > version.txt
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "GR framework is a graphics library for visualisation applications";
-    homepage = "https://gr-framework.org";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6a6ac68b11a7..452a68c3b325 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1091,6 +1091,7 @@ mapAliases {
   gprbuild-boot = gnatPackages.gprbuild-boot; # Added 2024-02-25;
 
   gqview = throw "'gqview' has been removed due to lack of maintenance upstream and depending on gtk2. Consider using 'gthumb' instead";
+  gr-framework = throw "gr-framework has been removed, as it was broken"; # Added 2025-08-25
   graalvmCEPackages = graalvmPackages; # Added 2024-08-10
   graalvm-ce = graalvmPackages.graalvm-ce; # Added 2024-08-10
   graalvm-oracle = graalvmPackages.graalvm-oracle; # Added 2024-12-17
