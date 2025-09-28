From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] wip
Date: Sun, 28 Sep 2025 16:08:08 +0000
Message-ID: <446934.patch.9b0d12d663eb@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/9b0d12d663eb1b9cf78c524e3e836e2af2cadd52
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/gn/gnome-ponytail-daemon/package.nix |  2 +-
 .../python-modules/ponytail/default.nix          | 16 +++++++++++++---
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix b/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
index 11f9004992d9..30c8bc7ce509 100644
--- a/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
+++ b/pkgs/by-name/gn/gnome-ponytail-daemon/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-0DvrYN/UP7SFNcVeh+3nuBUumiizFS+TAjFApu1oIIM=";
   };
 
-   mesonFlags = [
+  mesonFlags = [
     "-Dsystemd_user_unit_dir=${placeholder "out"}/lib/systemd/user"
   ];
 
diff --git a/pkgs/development/python-modules/ponytail/default.nix b/pkgs/development/python-modules/ponytail/default.nix
index c728fe5c6fde..0f5738d0d4d4 100644
--- a/pkgs/development/python-modules/ponytail/default.nix
+++ b/pkgs/development/python-modules/ponytail/default.nix
@@ -7,12 +7,13 @@
   ninja,
   fetchFromGitLab,
   pkg-config,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "ponytail";
   version = "0.0.12-dev";
-  format = "other";
+  pyproject = true;
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -22,10 +23,19 @@ buildPythonPackage rec {
     hash = "sha256-0DvrYN/UP7SFNcVeh+3nuBUumiizFS+TAjFApu1oIIM=";
   };
 
-  nativeBuildInputs = [
+  patchPhase = ''
+    echo '
+[project]
+name = "ponytail"
+version = "0.0.12-dev"
+    ' >> pyproject.toml
+    cat pyproject.toml
+  '';
+
+  build-system = [
     meson
     ninja
-    pkg-config
+    setuptools
   ];
 
   propagatedBuildInputs = [
