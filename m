From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] fishPlugins.fzf-fish: modernize
Date: Wed, 02 Sep 2026 15:52:30 +0000
Message-ID: <559194.patch.8ccdac291099@nixpkgs.nixlore.dev>
In-Reply-To: <559194@nixpkgs.nixlore.dev>
References: <559194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559194/commits/8ccdac291099e73f95de9e4664d9c36679ce98b0
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/fzf-fish.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/shells/fish/plugins/fzf-fish.nix b/pkgs/shells/fish/plugins/fzf-fish.nix
index 4036c1601c84..e5b6c9d7355f 100644
--- a/pkgs/shells/fish/plugins/fzf-fish.nix
+++ b/pkgs/shells/fish/plugins/fzf-fish.nix
@@ -14,14 +14,14 @@ let
   # we want `pkgs.fzf`, not `fishPlugins.fzf`
   inherit (pkgs) fzf;
 in
-buildFishPlugin rec {
+buildFishPlugin (finalAttrs: {
   pname = "fzf.fish";
   version = "11.0";
 
   src = fetchFromGitHub {
     owner = "PatrickF1";
     repo = "fzf.fish";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-H7HgYT+okuVXo2SinrSs+hxAKCn4Q4su7oMbebKd/7s=";
   };
 
@@ -60,7 +60,7 @@ buildFishPlugin rec {
   meta = {
     description = "Augment your fish command line with fzf key bindings";
     homepage = "https://github.com/PatrickF1/fzf.fish";
-    changelog = "https://github.com/PatrickF1/fzf.fish/releases/tag/${src.rev}";
+    changelog = "https://github.com/PatrickF1/fzf.fish/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       euxane
@@ -68,4 +68,4 @@ buildFishPlugin rec {
     ];
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
