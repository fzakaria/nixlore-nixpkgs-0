From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] pantheon.elementary-screenshot: Do not use portals
Date: Mon, 22 Dec 2025 03:01:15 +0000
Message-ID: <473151.patch.459f8731a161@nixpkgs.nixlore.dev>
In-Reply-To: <473151@nixpkgs.nixlore.dev>
References: <473151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473151/commits/459f8731a161c3e056fd53c8f909bc34cd8be6e9
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We disabled x-d-p-pantheon due to elementary/portals issue 157,
so hold back this since later versions enforce using portals.

(cherry picked from commit 4cdf8a951592893d58bb42c974b2c706ab23b762)
---
 .../apps/elementary-screenshot/default.nix    | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-screenshot/default.nix b/pkgs/desktops/pantheon/apps/elementary-screenshot/default.nix
index 141c494ef0d5..b16759e0de6e 100644
--- a/pkgs/desktops/pantheon/apps/elementary-screenshot/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-screenshot/default.nix
@@ -6,24 +6,27 @@
   ninja,
   pkg-config,
   vala,
-  wrapGAppsHook4,
+  wrapGAppsHook3,
   gdk-pixbuf,
   glib,
-  granite7,
-  gtk4,
-  libportal,
+  granite,
+  gtk3,
+  libhandy,
   nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
   pname = "elementary-screenshot";
-  version = "8.0.3";
+  # nixpkgs-update: no auto update
+  # We disabled x-d-p-pantheon due to https://github.com/elementary/portals/issues/157
+  # so hold back this before the issue is fixed since later versions enforce using portals.
+  version = "8.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "screenshot";
     rev = version;
-    hash = "sha256-nEJCyQs77zcUb9mc2dUBbZP3zWdPFHTOORROe3u6sSA=";
+    hash = "sha256-z7FP+OZYF/9YLXYCQF/ElihKjKHVfeHc38RHdPb2aIE=";
   };
 
   nativeBuildInputs = [
@@ -31,15 +34,15 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     vala
-    wrapGAppsHook4
+    wrapGAppsHook3
   ];
 
   buildInputs = [
     gdk-pixbuf
     glib
-    granite7
-    gtk4
-    libportal
+    granite
+    gtk3
+    libhandy
   ];
 
   passthru = {
