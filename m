From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stevia: 0.54.0 -> 0.59.0
Date: Thu, 19 Nov 2026 08:50:49 +0000
Message-ID: <590287.patch.94d8f5ccb74f@nixpkgs.nixlore.dev>
In-Reply-To: <590287@nixpkgs.nixlore.dev>
References: <590287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590287/commits/94d8f5ccb74f38a79a354df2cdec90aa04f72129
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stevia/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stevia/package.nix b/pkgs/by-name/st/stevia/package.nix
index f21bd9af3927..e68b765e2543 100644
--- a/pkgs/by-name/st/stevia/package.nix
+++ b/pkgs/by-name/st/stevia/package.nix
@@ -12,9 +12,12 @@
   cmake,
   feedbackd,
   fzf,
+  uim,
   glib,
   gmobile,
+  gst_all_1,
   gnome-desktop,
+  libsoup_3,
   gtk3,
   hunspell,
   json-glib,
@@ -26,19 +29,20 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "stevia";
-  version = "0.54.0";
+  version = "0.59.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World/Phosh";
     repo = "stevia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eCM2PSn0sDnL7iDbgt6phQsGmdeBfkVjOkxt42WxyXo=";
+    hash = "sha256-/yaXYxAQvpaoJqoMI2kP0VnonUpogz4D+eQ7jWAa3gQ=";
     # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
     forceFetchGit = true;
   };
 
   mesonFlags = [
+    "-Dgovarnam=disabled" # Isn't packaged as of now
     "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"
     "-Dsystemd_user_unit_dir=${placeholder "out"}/lib/systemd/user"
   ];
@@ -63,9 +67,14 @@ stdenv.mkDerivation (finalAttrs: {
     fzf
     glib.dev
     gmobile
+    gst_all_1.gstreamer
+    gst_all_1.gst-devtools
     gnome-desktop
     gtk3
     hunspell
+    libsoup_3
+    hunspell
+    uim
     json-glib
     libhandy
     libxkbcommon
