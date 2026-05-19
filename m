From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome2.gtksourceview: fix Darwin build
Date: Tue, 19 May 2026 11:19:28 +0000
Message-ID: <521903.patch.d8e818e9f5fb@nixpkgs.nixlore.dev>
In-Reply-To: <521903@nixpkgs.nixlore.dev>
References: <521903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521903/commits/d8e818e9f5fb4b614db8b7cef69dc4865843f278
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex:gpt-5.5
---
 pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix b/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix
index f7035701133f..4971a6f282e3 100644
--- a/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix
+++ b/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix
@@ -46,8 +46,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  # Fix build with gcc 14
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+  env = {
+    # Required by autoreconfHook to find gettext.m4 outside aclocal's default search path.
+    ACLOCAL = "aclocal -I ${gettext}/share/gettext/m4";
+    # Fix build with gcc 14.
+    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+  };
 
   nativeBuildInputs = [
     pkg-config
