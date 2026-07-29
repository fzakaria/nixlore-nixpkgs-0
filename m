From: "NilaTheDragon" <nilathedragon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-desktop: expose OpenGL driver path to thumbnail sandbox
Date: Wed, 29 Jul 2026 14:50:35 +0000
Message-ID: <547115.patch.ceeda2471382@nixpkgs.nixlore.dev>
In-Reply-To: <547115@nixpkgs.nixlore.dev>
References: <547115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547115/commits/ceeda24713827547ba4d252b8475fd3143127c26
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-desktop/bubblewrap-paths.patch | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnome-desktop/bubblewrap-paths.patch b/pkgs/by-name/gn/gnome-desktop/bubblewrap-paths.patch
index c31e093f4b7e..9cee631288af 100644
--- a/pkgs/by-name/gn/gnome-desktop/bubblewrap-paths.patch
+++ b/pkgs/by-name/gn/gnome-desktop/bubblewrap-paths.patch
@@ -2,7 +2,7 @@ diff --git a/libgnome-desktop/gnome-desktop-thumbnail-script.c b/libgnome-deskto
 index ddcc1511..546c2a36 100644
 --- a/libgnome-desktop/gnome-desktop-thumbnail-script.c
 +++ b/libgnome-desktop/gnome-desktop-thumbnail-script.c
-@@ -555,9 +555,9 @@ add_bwrap (GPtrArray   *array,
+@@ -555,9 +555,10 @@ add_bwrap (GPtrArray   *array,
    g_return_val_if_fail (script->s_infile != NULL, FALSE);
  
    add_args (array,
@@ -12,6 +12,7 @@ index ddcc1511..546c2a36 100644
 +	    "@bubblewrap_bin@",
 +	    "--ro-bind", "@storeDir@", "@storeDir@",
 +	    "--ro-bind-try", "/run/current-system", "/run/current-system",
++	    "--ro-bind-try", "/run/opengl-driver", "/run/opengl-driver",
  	    NULL);
  
    /* These directories might be symlinks into /usr/... */
