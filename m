From: "Ben Haskins" <ben.haskins@spang.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libportal: 0.9.1 -> 0.11.0
Date: Mon, 02 Nov 2026 14:10:18 +0000
Message-ID: <582244.patch.ff930013cc3b@nixpkgs.nixlore.dev>
In-Reply-To: <582244@nixpkgs.nixlore.dev>
References: <582244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582244/commits/ff930013cc3b1ec8f83a41fd4ed37567eba852f7
X-GitHub-Login: benhaskins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/flatpak/libportal/compare/0.9.1...0.11.0

Drop the Qt 6.9 private API patch (flatpak/libportal#200), which is
included since 0.10.0.

0.10.0 adds a clipboard API, which Deskflow needs for clipboard sharing on Wayland.
0.11.0 adds global shortcuts.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libportal/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libportal/package.nix b/pkgs/by-name/li/libportal/package.nix
index 13e196e9910d..18c695595d52 100644
--- a/pkgs/by-name/li/libportal/package.nix
+++ b/pkgs/by-name/li/libportal/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch2,
   meson,
   ninja,
   pkg-config,
@@ -22,7 +21,7 @@ assert
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libportal" + lib.optionalString (variant != null) "-${variant}";
-  version = "0.9.1";
+  version = "0.11.0";
 
   outputs = [
     "out"
@@ -34,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "flatpak";
     repo = "libportal";
     rev = finalAttrs.version;
-    sha256 = "sha256-CXI4rBr9wxLUX537d6SNNf8YFR/J6YdeROlFt3edeOU=";
+    sha256 = "sha256-9p1YniRgPxHGaV8hRwIyYaIrXDcXboq3kKHZ6xrJn70=";
   };
 
   depsBuildBuild = [
@@ -69,15 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.qtbase
   ];
 
-  patches = [
-    # See https://github.com/flatpak/libportal/pull/200
-    (fetchpatch2 {
-      name = "libportal-fix-qt6.9-private-api-usage.patch";
-      url = "https://github.com/flatpak/libportal/commit/796053d2eebe4532aad6bd3fd80cdf3b197806ec.patch?full_index=1";
-      hash = "sha256-TPIKKnZCcp/bmmsaNlDxAsKLTBe6BKPCTOutLjXPCHQ=";
-    })
-  ];
-
   mesonFlags = [
     (lib.mesonEnable "backend-gtk3" (variant == "gtk3"))
     (lib.mesonEnable "backend-gtk4" (variant == "gtk4"))
