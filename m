From: "Muddyblack" <70057554+Muddyblack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixdatifier, nixdatifier-cli: use build-platform bash for completions
Date: Wed, 14 Oct 2026 21:49:22 +0000
Message-ID: <574161.patch.3398c5c9f51d@nixpkgs.nixlore.dev>
In-Reply-To: <574161@nixpkgs.nixlore.dev>
References: <574161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574161/commits/3398c5c9f51d278b8aa0eeebdb3108d670cd56a6
X-GitHub-Login: Muddyblack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixdatifier-cli/package.nix | 2 +-
 pkgs/by-name/ni/nixdatifier/package.nix     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixdatifier-cli/package.nix b/pkgs/by-name/ni/nixdatifier-cli/package.nix
index b333c75aa475..d2777df38986 100644
--- a/pkgs/by-name/ni/nixdatifier-cli/package.nix
+++ b/pkgs/by-name/ni/nixdatifier-cli/package.nix
@@ -74,7 +74,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -Dm644 icon-emblem.svg "$out/share/icons/hicolor/scalable/apps/nixdatifier.svg"
     cp -r contents/tools contents/code contents/icons "$dest/contents/"
     for shell in bash zsh fish; do
-      ${lib.getExe bash} contents/tools/sh/nixdatifier completion $shell > nixdatifier.$shell
+      bash contents/tools/sh/nixdatifier completion $shell > nixdatifier.$shell
     done
     installShellCompletion --cmd nixdatifier \
       --bash nixdatifier.bash --zsh nixdatifier.zsh --fish nixdatifier.fish
diff --git a/pkgs/by-name/ni/nixdatifier/package.nix b/pkgs/by-name/ni/nixdatifier/package.nix
index cf758a6c47ac..df587e0bb9f6 100644
--- a/pkgs/by-name/ni/nixdatifier/package.nix
+++ b/pkgs/by-name/ni/nixdatifier/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     for shell in bash zsh fish; do
-      ${lib.getExe bash} $out/share/nixdatifier/package/contents/tools/sh/nixdatifier completion $shell > nixdatifier.$shell
+      bash $out/share/nixdatifier/package/contents/tools/sh/nixdatifier completion $shell > nixdatifier.$shell
     done
     installShellCompletion --cmd nixdatifier \
       --bash nixdatifier.bash --zsh nixdatifier.zsh --fish nixdatifier.fish
