From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] fishPlugins.tide: modernize
Date: Wed, 02 Sep 2026 15:52:38 +0000
Message-ID: <559194.patch.ef2c6597b958@nixpkgs.nixlore.dev>
In-Reply-To: <559194@nixpkgs.nixlore.dev>
References: <559194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559194/commits/ef2c6597b958163fe7daac98dd3cb5528e995e4f
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/tide.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/shells/fish/plugins/tide.nix b/pkgs/shells/fish/plugins/tide.nix
index e53f0cdaf3de..95382149eb80 100644
--- a/pkgs/shells/fish/plugins/tide.nix
+++ b/pkgs/shells/fish/plugins/tide.nix
@@ -3,17 +3,16 @@
   buildFishPlugin,
   fetchFromGitHub,
 }:
-
 # Due to a quirk in tide breaking wrapFish, we need to add additional commands in the config.fish
 # Refer to the following comment to get you setup: https://github.com/NixOS/nixpkgs/pull/201646#issuecomment-1320893716
-buildFishPlugin rec {
+buildFishPlugin (finalAttrs: {
   pname = "tide";
   version = "6.2.0";
 
   src = fetchFromGitHub {
     owner = "IlanCosman";
     repo = "tide";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-1ApDjBUZ1o5UyfQijv9a3uQJ/ZuQFfpNmHiDWzoHyuw=";
   };
 
@@ -28,4 +27,4 @@ buildFishPlugin rec {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.jocelynthode ];
   };
-}
+})
