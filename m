From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] gtk4: propagate `x11Support` further
Date: Fri, 25 Jul 2025 18:59:12 +0000
Message-ID: <428426.patch.c364e9dff157@nixpkgs.nixlore.dev>
In-Reply-To: <428426@nixpkgs.nixlore.dev>
References: <428426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428426/commits/c364e9dff1574c5f5b629be4b106365df0892158
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/4.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 4f1ce75a1ac1..034b1b8bef2c 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -163,11 +163,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [
     # Required by pkg-config files.
-    cairo
+    (cairo.override { inherit x11Support; })
     gdk-pixbuf
     glib
     graphene
-    pango
+    (pango.override { inherit x11Support; })
   ]
   ++ lib.optionals waylandSupport [
     wayland
