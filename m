From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rocketchat-desktop: 4.17.1 -> 4.18.2
Date: Tue, 27 Oct 2026 20:13:39 +0000
Message-ID: <579774.patch.d2aa6c7709e4@nixpkgs.nixlore.dev>
In-Reply-To: <579774@nixpkgs.nixlore.dev>
References: <579774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579774/commits/d2aa6c7709e478c59190fa1ebce2dcfb711cfdf8
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 380b05bf30ce40b4f55beaf8550d7813f1826b5e)

Hashes differ from the original commit, as the src postFetch patch and
yarn-berry 4.18 from d251914e2366 are not on release-26.05.

Assisted-by: opencode + claude opus 5.5
---
 pkgs/by-name/ro/rocketchat-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rocketchat-desktop/package.nix b/pkgs/by-name/ro/rocketchat-desktop/package.nix
index da0588738826..77433215fb7f 100644
--- a/pkgs/by-name/ro/rocketchat-desktop/package.nix
+++ b/pkgs/by-name/ro/rocketchat-desktop/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocketchat-desktop";
-  version = "4.17.1";
+  version = "4.18.2";
 
   src = fetchFromGitHub {
     owner = "RocketChat";
     repo = "Rocket.Chat.Electron";
     tag = finalAttrs.version;
-    hash = "sha256-nnV4UTCASBnEZmv6lpNm7zB9OmJZomWhnBlyNIfKZB0=";
+    hash = "sha256-x8B806RziRk3/PGdy081teX+0fKTlKXwsYQkFtUV9mM=";
   };
 
   patches = [
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes patches;
-    hash = "sha256-ZG7bajXmzAtSHXxbgh0N8jxUyQLrm5Km9yDaAPZh/V4=";
+    hash = "sha256-WPOGfFgUDFcer/7MSxTC8E+yFJJ/P0NdwekISFX1t9I=";
   };
 
   nativeBuildInputs = [
