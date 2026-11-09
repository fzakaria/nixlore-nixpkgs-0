From: "Alessio Caiazza" <code.git@caiazza.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] radicle-desktop: fetch from radicle-gui
Date: Mon, 09 Nov 2026 09:49:43 +0000
Message-ID: <585349.patch.5800454ccc4d@nixpkgs.nixlore.dev>
In-Reply-To: <585349@nixpkgs.nixlore.dev>
References: <585349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585349/commits/5800454ccc4d781398984866dfb6445f73186993
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved radicle-desktop into the desktop/ folder of the
radicle-gui monorepo, next to radicle-explorer, and froze the old
repository. Release tags were carried over as releases/desktop/X.Y.Z;
releases/desktop/0.17.0 points at the same commit as the old
releases/0.17.0, so the source hash is unchanged.

seed.radicle.dev has an operational issue and does not serve the new
canonical tags. Fetch from oak.radicle.garden, as recommended by a
radicle-desktop delegate:
https://radicle.zulipchat.com/#narrow/channel/409174-Announcements/topic/radicle-desktop.20v0.2E18.2E0/near/638659010

radicle-gui also tags explorer releases as releases/X.Y.Z, so restrict
the update script to releases/desktop/ tags. Otherwise it would pick
explorer 0.29.0.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ra/radicle-desktop/package.nix | 10 +++++-----
 pkgs/by-name/ra/radicle-desktop/update.sh   |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index 802dc464958c..24ff845ca2ac 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -30,9 +30,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.17.0";
 
   src = fetchFromRadicle {
-    seed = "seed.radicle.dev";
-    repo = "z4D5UCArafTzTQpDZNQRuqswh3ury";
-    tag = "releases/${finalAttrs.version}";
+    seed = "oak.radicle.garden";
+    repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
+    tag = "releases/desktop/${finalAttrs.version}";
     hash = "sha256-xp9+pAi529B5WAznRRVJExOlZp/qhPWztZJ5/NyxsIY=";
     leaveDotGit = true;
     postFetch = ''
@@ -130,8 +130,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Radicle desktop app";
-    homepage = "https://radicle.network/nodes/seed.radicle.dev/rad:z4D5UCArafTzTQpDZNQRuqswh3ury";
-    changelog = "https://radicle.network/nodes/seed.radicle.dev/rad:z4D5UCArafTzTQpDZNQRuqswh3ury/tree/CHANGELOG.md";
+    homepage = "https://radicle.network/nodes/oak.radicle.garden/rad:z4V1sjrXqjvFdnCUbxPFqd5p4DtH5/tree/desktop";
+    changelog = "https://radicle.network/nodes/oak.radicle.garden/rad:z4V1sjrXqjvFdnCUbxPFqd5p4DtH5/tree/desktop/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
     teams = [ lib.teams.radicle ];
diff --git a/pkgs/by-name/ra/radicle-desktop/update.sh b/pkgs/by-name/ra/radicle-desktop/update.sh
index 4d1916a56aec..5aff4487969c 100755
--- a/pkgs/by-name/ra/radicle-desktop/update.sh
+++ b/pkgs/by-name/ra/radicle-desktop/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p coreutils gnugrep common-updater-scripts nix-update
 
-version=$(list-git-tags | grep -oP '^releases/\K\d+\.\d+\.\d+$' | sort -rV | head -1)
+version=$(list-git-tags | grep -oP '^releases/desktop/\K\d+\.\d+\.\d+$' | sort -rV | head -1)
 nix-update --version="$version" radicle-desktop
