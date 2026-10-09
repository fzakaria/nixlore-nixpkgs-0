From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] phosh: 0.54.0 -> 0.59.0
Date: Fri, 09 Oct 2026 23:12:11 +0000
Message-ID: <572284.patch.864b8cea7cba@nixpkgs.nixlore.dev>
In-Reply-To: <572284@nixpkgs.nixlore.dev>
References: <572284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572284/commits/864b8cea7cba8d5c12287d565f162ea08e19b9b6
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phosh/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ph/phosh/package.nix b/pkgs/by-name/ph/phosh/package.nix
index bf87aff70d8f..4c1c8d8caac5 100644
--- a/pkgs/by-name/ph/phosh/package.nix
+++ b/pkgs/by-name/ph/phosh/package.nix
@@ -2,6 +2,7 @@
   appstream,
   callaudiod,
   dbus,
+  dconf,
   docutils,
   evince,
   evolution-data-server,
@@ -32,6 +33,7 @@
   nixosTests,
   pam,
   phoc,
+  pipewire,
   pkg-config,
   polkit,
   pulseaudio,
@@ -55,8 +57,6 @@ let
     repo = "libcall-ui";
     tag = "v0.1.5";
     hash = "sha256-4lSTwSRZditK51N/4s3tmIOgffe5+WyKxVq2IGqWRn4=";
-    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
   };
 
   # Derived from subprojects/gvc.wrap
@@ -64,15 +64,13 @@ let
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "libgnome-volume-control";
-    rev = "d2442f455844e5292cb4a74ffc66ecc8d7595a9f";
-    hash = "sha256-10n441b7m/mvQRdrmEsxGxqjKUWzjGvnzJy256NZN5s=";
-    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
+    rev = "0a4eda0cdc2deb352bebc70ec697c42af46094e4";
+    hash = "sha256-4s9S6m/rcroR38FSnLeWKZhnym4KROfibgRCjpGMKpY=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "phosh";
-  version = "0.54.0";
+  version = "0.59.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -80,9 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Phosh";
     repo = "phosh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gByZRyUe17JY5imgtRdubJl1VH1JxlzmDQkHOtEIvj8=";
-    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
-    forceFetchGit = true;
+    hash = "sha256-C2vnZYaR7i3z+IRRuYD8XK9D0i2oEQF9P/gU+pJJ4/c=";
   };
 
   nativeBuildInputs = [
@@ -100,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     appstream
     callaudiod
+    dconf
     evince
     evolution-data-server
     feedbackd
@@ -119,6 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     networkmanager
     pam
     phoc
+    pipewire
     polkit
     pulseaudio
     qrcodegen
