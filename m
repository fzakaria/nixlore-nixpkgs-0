From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iconpack-obsidian: run preInstall and postInstall hooks
Date: Thu, 18 Sep 2025 22:46:23 +0000
Message-ID: <444154.patch.f686d372a0a9@nixpkgs.nixlore.dev>
In-Reply-To: <444154@nixpkgs.nixlore.dev>
References: <444154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444154/commits/f686d372a0a9f7bb890d84939b02253ab2168d3a
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/iconpack-obsidian/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ic/iconpack-obsidian/package.nix b/pkgs/by-name/ic/iconpack-obsidian/package.nix
index d0bc17752aff..bf82309f6a84 100644
--- a/pkgs/by-name/ic/iconpack-obsidian/package.nix
+++ b/pkgs/by-name/ic/iconpack-obsidian/package.nix
@@ -31,6 +31,8 @@ stdenvNoCC.mkDerivation rec {
   dontDropIconThemeCache = true;
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/icons
     mv Obsidian* $out/share/icons
 
@@ -49,6 +51,8 @@ stdenvNoCC.mkDerivation rec {
       rm -f "$broken_symlink"
       ln -s "$target_svg" "$broken_symlink"
     fi
+
+    runHook postInstall
   '';
 
   meta = with lib; {
