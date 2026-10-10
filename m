From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: drop redundant rec from mkDerivation
Date: Sat, 10 Oct 2026 15:00:35 +0000
Message-ID: <572516.patch.a74a34ccd16a@nixpkgs.nixlore.dev>
In-Reply-To: <572516@nixpkgs.nixlore.dev>
References: <572516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572516/commits/a74a34ccd16aae8b69d755484323d7b6da29d59e
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/qtermwidget/default.nix                      | 2 +-
 .../compilers/dart/package-source-builders/fvp/default.nix      | 2 +-
 .../compilers/dart/package-source-builders/printing/default.nix | 2 +-
 .../dart/package-source-builders/system-tray/default.nix        | 2 +-
 .../dart/package-source-builders/xdg_directories/default.nix    | 2 +-
 pkgs/development/libraries/aqbanking/default.nix                | 2 +-
 pkgs/games/dwarf-fortress/dwarf-therapist/default.nix           | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/lxqt/qtermwidget/default.nix b/pkgs/desktops/lxqt/qtermwidget/default.nix
index b09170f30dda..b75c7ba4faf1 100644
--- a/pkgs/desktops/lxqt/qtermwidget/default.nix
+++ b/pkgs/desktops/lxqt/qtermwidget/default.nix
@@ -11,7 +11,7 @@
   version ? "2.4.0",
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "qtermwidget";
   inherit version;
 
diff --git a/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix b/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
index 4c5c13d12f11..89886d91fc30 100644
--- a/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
@@ -5,7 +5,7 @@
 
 { version, src, ... }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "fvp";
   inherit version src;
   inherit (src) passthru;
diff --git a/pkgs/development/compilers/dart/package-source-builders/printing/default.nix b/pkgs/development/compilers/dart/package-source-builders/printing/default.nix
index 7fa7aab56fa6..0b52abcfa755 100644
--- a/pkgs/development/compilers/dart/package-source-builders/printing/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/printing/default.nix
@@ -7,7 +7,7 @@
 
 { version, src, ... }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "printing";
   inherit version src;
   inherit (src) passthru;
diff --git a/pkgs/development/compilers/dart/package-source-builders/system-tray/default.nix b/pkgs/development/compilers/dart/package-source-builders/system-tray/default.nix
index 48370fe50440..aa7466f2fc8b 100644
--- a/pkgs/development/compilers/dart/package-source-builders/system-tray/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/system-tray/default.nix
@@ -5,7 +5,7 @@
 
 { version, src, ... }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "system-tray";
   inherit version src;
   inherit (src) passthru;
diff --git a/pkgs/development/compilers/dart/package-source-builders/xdg_directories/default.nix b/pkgs/development/compilers/dart/package-source-builders/xdg_directories/default.nix
index e439ba4c0648..e0bcece7995d 100644
--- a/pkgs/development/compilers/dart/package-source-builders/xdg_directories/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/xdg_directories/default.nix
@@ -5,7 +5,7 @@
 
 { version, src, ... }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "xdg_directories";
   inherit version src;
   inherit (src) passthru;
diff --git a/pkgs/development/libraries/aqbanking/default.nix b/pkgs/development/libraries/aqbanking/default.nix
index 8d476c108a34..f31d9c6210de 100644
--- a/pkgs/development/libraries/aqbanking/default.nix
+++ b/pkgs/development/libraries/aqbanking/default.nix
@@ -16,7 +16,7 @@
 let
   inherit ((import ./sources.nix).aqbanking) hash releaseId version;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "aqbanking";
   inherit version;
 
diff --git a/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix b/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
index 4f4f0f629fb4..a9d04d70ddb8 100644
--- a/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
+++ b/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
@@ -14,7 +14,7 @@
   hash ? dfVersions.therapist.git.outputHash,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "dwarf-therapist";
 
   inherit version;
