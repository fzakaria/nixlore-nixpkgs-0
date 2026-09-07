From: "Victor Fuentes" <vlinkz@snowflakeos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: watch XDG state profiles for application changes
Date: Mon, 07 Sep 2026 20:42:13 +0000
Message-ID: <561023.patch.6f4cf54e0769@nixpkgs.nixlore.dev>
In-Reply-To: <561023@nixpkgs.nixlore.dev>
References: <561023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561023/commits/6f4cf54e0769c50767413e91808eb3b6573f58bc
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make glib patch watch $XDG_STATE_HOME/nix/profiles for appinfo changes in
addition to /nix/var/nix/profiles and /nix/var/nix/profiles/system/sw/share.

Without this change glib will not detect changes after nix profile install
or home-manager switch if they target ~/.local/state/nix/profiles.
---
 pkgs/by-name/gl/glib/glib-appinfo-watch.patch | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gl/glib/glib-appinfo-watch.patch b/pkgs/by-name/gl/glib/glib-appinfo-watch.patch
index 43641301d3ef..c99b9e9e9768 100644
--- a/pkgs/by-name/gl/glib/glib-appinfo-watch.patch
+++ b/pkgs/by-name/gl/glib/glib-appinfo-watch.patch
@@ -47,15 +47,15 @@ index 87db7a97a..2e1689ed7 100644
      {
        gchar *alternative_dir;
  
-@@ -1650,6 +1660,40 @@ desktop_file_dirs_lock (void)
+@@ -1650,6 +1660,47 @@ desktop_file_dirs_lock (void)
        for (i = 0; dirs[i]; i++)
          g_ptr_array_add (desktop_file_dirs, desktop_file_dir_new (dirs[i]));
  
 +      {
-+        /* Monitor the system and user profile under /nix/var/nix/profiles and
-+         * treat modifications to them as if they were modifications to their
-+         * /share sub-directory.  */
++        /* Monitor the system and user profiles and treat modifications to them
++         * as if they were modifications to their /share sub-directory.  */
 +        const gchar *user;
++        gchar *profile_dir, *user_data_dir;
 +        DesktopFileDir *system_profile_dir, *user_profile_dir, *user_env_dir;
 +
 +        system_profile_dir =
@@ -63,10 +63,17 @@ index 87db7a97a..2e1689ed7 100644
 +        system_profile_dir->nix_profile_watch_dir = g_strdup ("/nix/var/nix/profiles");
 +        g_ptr_array_add (desktop_file_dirs, desktop_file_dir_ref (system_profile_dir));
 +
++        profile_dir = g_build_filename (g_get_user_state_dir (), "nix", "profiles", NULL);
++        user_data_dir = g_build_filename (profile_dir, "profile", "share", NULL);
++        user_profile_dir = desktop_file_dir_new (user_data_dir);
++        user_profile_dir->nix_profile_watch_dir = profile_dir;
++        g_ptr_array_add (desktop_file_dirs, user_profile_dir);
++        g_free (user_data_dir);
++
 +        user = g_get_user_name ();
 +        if (user != NULL)
 +          {
-+            gchar *profile_dir, *user_data_dir, *env_dir, *env_data_dir;
++            gchar *env_dir, *env_data_dir;
 +
 +            profile_dir = g_build_filename ("/nix/var/nix/profiles/per-user", user, NULL);
 +            user_data_dir = g_build_filename (profile_dir, "profile", "share", NULL);
