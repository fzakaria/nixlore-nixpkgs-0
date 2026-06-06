From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "pantheon.elementary-screenshot: Do not use portals"
Date: Sat, 06 Jun 2026 15:13:24 +0000
Message-ID: <528840.patch.59ff192e1252@nixpkgs.nixlore.dev>
In-Reply-To: <528840@nixpkgs.nixlore.dev>
References: <528840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528840/commits/59ff192e1252204207a3302235825c61a61c3e78
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4cdf8a951592893d58bb42c974b2c706ab23b762.

We have re-enabled x-d-p-pantheon.

(cherry picked from commit 89a360d8dad2acd8fbf7ef41c48309a102ccfd95)
---
 .../apps/elementary-screenshot/default.nix    | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-screenshot/default.nix b/pkgs/desktops/pantheon/apps/elementary-screenshot/default.nix
index b16759e0de6e..141c494ef0d5 100644
--- a/pkgs/desktops/pantheon/apps/elementary-screenshot/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-screenshot/default.nix
@@ -6,27 +6,24 @@
   ninja,
   pkg-config,
   vala,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   gdk-pixbuf,
   glib,
-  granite,
-  gtk3,
-  libhandy,
+  granite7,
+  gtk4,
+  libportal,
   nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
   pname = "elementary-screenshot";
-  # nixpkgs-update: no auto update
-  # We disabled x-d-p-pantheon due to https://github.com/elementary/portals/issues/157
-  # so hold back this before the issue is fixed since later versions enforce using portals.
-  version = "8.0.0";
+  version = "8.0.3";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "screenshot";
     rev = version;
-    hash = "sha256-z7FP+OZYF/9YLXYCQF/ElihKjKHVfeHc38RHdPb2aIE=";
+    hash = "sha256-nEJCyQs77zcUb9mc2dUBbZP3zWdPFHTOORROe3u6sSA=";
   };
 
   nativeBuildInputs = [
@@ -34,15 +31,15 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     vala
-    wrapGAppsHook3
+    wrapGAppsHook4
   ];
 
   buildInputs = [
     gdk-pixbuf
     glib
-    granite
-    gtk3
-    libhandy
+    granite7
+    gtk4
+    libportal
   ];
 
   passthru = {
