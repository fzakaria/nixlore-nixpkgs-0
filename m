From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] fishPlugins.plugin-git: modernize
Date: Wed, 02 Sep 2026 15:52:34 +0000
Message-ID: <559194.patch.7427b2359833@nixpkgs.nixlore.dev>
In-Reply-To: <559194@nixpkgs.nixlore.dev>
References: <559194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559194/commits/7427b2359833c4d0d158af409db97c7192c8b7f3
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/plugin-git.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/shells/fish/plugins/plugin-git.nix b/pkgs/shells/fish/plugins/plugin-git.nix
index 523d90582e29..ad64be7edb63 100644
--- a/pkgs/shells/fish/plugins/plugin-git.nix
+++ b/pkgs/shells/fish/plugins/plugin-git.nix
@@ -3,26 +3,25 @@
   buildFishPlugin,
   fetchFromGitHub,
 }:
-
-buildFishPlugin rec {
+buildFishPlugin (finalAttrs: {
   pname = "plugin-git";
   version = "0.4";
 
   src = fetchFromGitHub {
     owner = "jhillyerd";
     repo = "plugin-git";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-2+CX9ZGNkois7h3m30VG19Cf4ykRdoiPpEVxJMk75I4=";
   };
 
   meta = {
     description = "Git plugin for fish (similar to oh-my-zsh git)";
     homepage = "https://github.com/jhillyerd/plugin-git";
-    changelog = "https://github.com/jhillyerd/plugin-git/releases/tag/v${version}";
+    changelog = "https://github.com/jhillyerd/plugin-git/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       GaetanLepage
       unsolvedcypher
     ];
   };
-}
+})
