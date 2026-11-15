From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] cinnamon-session: 6.6.4 -> 6.8.0
Date: Sun, 15 Nov 2026 05:49:12 +0000
Message-ID: <588480.patch.8f2ff9c22ec2@nixpkgs.nixlore.dev>
In-Reply-To: <588480@nixpkgs.nixlore.dev>
References: <588480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588480/commits/8f2ff9c22ec2d6aff94ce924c4e5c1becba421f2
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon-session/compare/6.6.4...6.8.0
---
 pkgs/by-name/ci/cinnamon-session/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-session/package.nix b/pkgs/by-name/ci/cinnamon-session/package.nix
index dbdaddc1cfc7..434a5e626bf0 100644
--- a/pkgs/by-name/ci/cinnamon-session/package.nix
+++ b/pkgs/by-name/ci/cinnamon-session/package.nix
@@ -7,7 +7,6 @@
   gsettings-desktop-schemas,
   gtk3,
   libcanberra,
-  libxslt,
   meson,
   ninja,
   pkg-config,
@@ -39,13 +38,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon-session";
-  version = "6.6.4";
+  version = "6.8.0";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-session";
     tag = finalAttrs.version;
-    hash = "sha256-rx7+tBXQ9kvnRYNxgF1QXyhk9NamUIjti/6GGrACYU0=";
+    hash = "sha256-DAJpmnWRYSJNUQ6S5jxQM5IrnbdImVQ/CR5UAAOcQG4=";
   };
 
   buildInputs = [
@@ -80,7 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
     libexecinfo
     python3
     pkg-config
-    libxslt
   ];
 
   mesonFlags = [
@@ -101,6 +99,8 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
+  env.PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "${placeholder "out"}/lib/systemd/user";
+
   meta = {
     homepage = "https://github.com/linuxmint/cinnamon-session";
     description = "Cinnamon session manager";
