From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iconpack-obsidian: fix broken symlink
Date: Thu, 18 Sep 2025 22:46:22 +0000
Message-ID: <444154.patch.df850eab1643@nixpkgs.nixlore.dev>
In-Reply-To: <444154@nixpkgs.nixlore.dev>
References: <444154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444154/commits/df850eab1643cf713f44275015f8a6d6b578941d
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/iconpack-obsidian/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ic/iconpack-obsidian/package.nix b/pkgs/by-name/ic/iconpack-obsidian/package.nix
index e349b8f291c5..d0bc17752aff 100644
--- a/pkgs/by-name/ic/iconpack-obsidian/package.nix
+++ b/pkgs/by-name/ic/iconpack-obsidian/package.nix
@@ -37,6 +37,18 @@ stdenvNoCC.mkDerivation rec {
     for theme in $out/share/icons/*; do
       gtk-update-icon-cache $theme
     done
+
+    # Fix broken symlink only if needed
+    # https://github.com/NixOS/nixpkgs/issues/394218
+
+    broken_symlink="$out/share/icons/Obsidian/actions/96/lock.svg"
+    target_svg="$out/share/icons/Obsidian/actions/scalable/system-lock-screen.svg"
+
+    if [ -h "$broken_symlink" ] && [ ! -e "$broken_symlink" ]; then
+      echo "=== Fixing broken symlink: $broken_symlink"
+      rm -f "$broken_symlink"
+      ln -s "$target_svg" "$broken_symlink"
+    fi
   '';
 
   meta = with lib; {
