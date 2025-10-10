From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] pantheon.wingpanel: Propagate glib, gtk3
Date: Fri, 10 Oct 2025 14:27:05 +0000
Message-ID: <450691.patch.cfd48832c25b@nixpkgs.nixlore.dev>
In-Reply-To: <450691@nixpkgs.nixlore.dev>
References: <450691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450691/commits/cfd48832c25b9aa00255dd2a5a58331caa939dad
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are listed in `Requires` in wingpanel.pc.
---
 pkgs/desktops/pantheon/desktop/wingpanel/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/pantheon/desktop/wingpanel/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
index c614ca8930b4..2288d8908232 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
@@ -10,6 +10,7 @@
   ninja,
   vala,
   gala,
+  glib,
   gtk3,
   libgee,
   granite,
@@ -54,13 +55,17 @@ stdenv.mkDerivation rec {
     elementary-icon-theme
     gala
     granite
-    gtk3
     json-glib
     libgee
     mutter
     wayland
   ];
 
+  propagatedBuildInputs = [
+    glib
+    gtk3
+  ];
+
   preFixup = ''
     gappsWrapperArgs+=(
       # this GTK theme is required
