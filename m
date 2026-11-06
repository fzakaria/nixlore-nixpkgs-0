From: "Clemens Boos" <clemensboos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-papirus-folders: keep the icon theme caches
Date: Fri, 06 Nov 2026 19:07:36 +0000
Message-ID: <584127.patch.2792c755b828@nixpkgs.nixlore.dev>
In-Reply-To: <584127@nixpkgs.nixlore.dev>
References: <584127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584127/commits/2792c755b828e7d52201efcff9e80e2231476e39
X-GitHub-Login: ClemensB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this theme selected, every GTK3 program start takes about 160 ms
longer than with the cache (4 ms), measured: long enough that a
launcher such as wofi, opened and typed into straight away, loses the
first keystrokes. GTK3 falls back to scanning the theme directories
because the package ships no icon-theme.cache.

It builds one: installPhase runs gtk-update-icon-cache for each
Papirus theme. gtk3's setup hook then deletes every icon-theme.cache
again in preFixupPhases, which dontFixup does not skip. Setting
dontDropIconThemeCache keeps them, as papirus-icon-theme already does.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ca/catppuccin-papirus-folders/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix b/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
index 6292184270fe..ad0f5c6b97e0 100644
--- a/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
+++ b/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
@@ -62,6 +62,9 @@ lib.checkListOfEnum "${pname}: accent colors" validAccents [ accent ] lib.checkL
     # This takes a horribly long time, and there's nothing to fixup in
     # this package.
     dontFixup = true;
+    # Keep the icon-theme.cache files built in installPhase: gtk3's setup
+    # hook removes them in preFixupPhases, which dontFixup does not skip.
+    dontDropIconThemeCache = true;
     nativeBuildInputs = [
       gtk3
       getent
