From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] hyprland: set GIT_COMMITS to an actual number (and not a hash)
Date: Mon, 12 Jan 2026 14:28:57 +0000
Message-ID: <479367.patch.c2e974057b6b@nixpkgs.nixlore.dev>
In-Reply-To: <479367@nixpkgs.nixlore.dev>
References: <479367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479367/commits/c2e974057b6b2ddb47de50cd01b5a31ed1768fb9
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index d21d7f572c96..215cc6a4560b 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -116,7 +116,9 @@ customStdenv.mkDerivation (finalAttrs: {
   # variables used by CMake, and shown in `hyprctl version`
   env = {
     GIT_BRANCH = info.branch;
-    GIT_COMMITS = info.commit_hash;
+    # The amount of commits altogether. Not really worth getting that info from
+    # GitHub's API, so we set a dummy value.
+    GIT_COMMITS = "-1";
     GIT_COMMIT_DATE = info.date;
     GIT_DIRTY = "clean";
     GIT_COMMIT_HASH = info.commit_hash;
