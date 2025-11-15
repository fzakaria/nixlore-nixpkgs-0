From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pantheon.elementary-notifications: 8.1.0 -> 8.1.1
Date: Sat, 15 Nov 2025 12:55:42 +0000
Message-ID: <461908.patch.9c9c20922fb4@nixpkgs.nixlore.dev>
In-Reply-To: <461908@nixpkgs.nixlore.dev>
References: <461908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461908/commits/9c9c20922fb4194a8286b071801c43849085c033
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/notifications/compare/8.1.0...8.1.1
---
 .../elementary-notifications/default.nix      | 36 +++++++++++--------
 1 file changed, 21 insertions(+), 15 deletions(-)

diff --git a/pkgs/desktops/pantheon/services/elementary-notifications/default.nix b/pkgs/desktops/pantheon/services/elementary-notifications/default.nix
index 29786e6ef51d..f3c77bfff64e 100644
--- a/pkgs/desktops/pantheon/services/elementary-notifications/default.nix
+++ b/pkgs/desktops/pantheon/services/elementary-notifications/default.nix
@@ -7,42 +7,48 @@
   ninja,
   pkg-config,
   vala,
-  gtk3,
+  gtk4,
   glib,
-  granite,
-  libgee,
-  libhandy,
-  libcanberra-gtk3,
-  wrapGAppsHook3,
+  granite7,
+  libadwaita,
+  libcanberra,
+  wayland-scanner,
+  wrapGAppsHook4,
 }:
 
 stdenv.mkDerivation rec {
   pname = "elementary-notifications";
-  version = "8.1.0";
+  version = "8.1.1";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "notifications";
-    rev = version;
-    sha256 = "sha256-2+LV3O2V42gI+ysVoeO9KpLqmAj/Zk5F8LzO2RNZ1ZY=";
+    tag = version;
+    hash = "sha256-V884jv7bleDMsuZDkodyeNBhStIoNPNxfT6mz1YjHXE=";
   };
 
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     glib # for glib-compile-schemas
     meson
     ninja
     pkg-config
     vala
-    wrapGAppsHook3
+    wayland-scanner
+    wrapGAppsHook4
   ];
 
   buildInputs = [
     glib
-    granite
-    gtk3
-    libcanberra-gtk3
-    libgee
-    libhandy
+    granite7
+    gtk4
+    libadwaita
+    libcanberra
   ];
 
   passthru = {
