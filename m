From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] fishPlugins.async-prompt: modernize
Date: Wed, 02 Sep 2026 15:52:23 +0000
Message-ID: <559194.patch.90289e8952aa@nixpkgs.nixlore.dev>
In-Reply-To: <559194@nixpkgs.nixlore.dev>
References: <559194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559194/commits/90289e8952aa1f0229ebce42f4616ea276612081
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ap: fixup
---
 pkgs/shells/fish/plugins/async-prompt.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/shells/fish/plugins/async-prompt.nix b/pkgs/shells/fish/plugins/async-prompt.nix
index e96a8465cc0a..ce180e4ba98d 100644
--- a/pkgs/shells/fish/plugins/async-prompt.nix
+++ b/pkgs/shells/fish/plugins/async-prompt.nix
@@ -3,15 +3,14 @@
   buildFishPlugin,
   fetchFromGitHub,
 }:
-
-buildFishPlugin rec {
+buildFishPlugin (finalAttrs: {
   pname = "async-prompt";
   version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "acomagu";
     repo = "fish-async-prompt";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-HWW9191RP//48HkAHOZ7kAAAPSBKZ+BW2FfCZB36Y+g=";
   };
 
@@ -24,4 +23,4 @@ buildFishPlugin rec {
       samasaur
     ];
   };
-}
+})
