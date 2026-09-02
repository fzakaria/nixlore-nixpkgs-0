From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] fishPlugins.nvm: modernize
Date: Wed, 02 Sep 2026 15:52:33 +0000
Message-ID: <559194.patch.59bc5df7bf6e@nixpkgs.nixlore.dev>
In-Reply-To: <559194@nixpkgs.nixlore.dev>
References: <559194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559194/commits/59bc5df7bf6ed7c8b4317240a8c4f7a5c08acb4b
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/nvm.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/shells/fish/plugins/nvm.nix b/pkgs/shells/fish/plugins/nvm.nix
index 03a0f9137b98..306bcd8214b8 100644
--- a/pkgs/shells/fish/plugins/nvm.nix
+++ b/pkgs/shells/fish/plugins/nvm.nix
@@ -3,22 +3,22 @@
   fetchFromGitHub,
   lib,
 }:
-buildFishPlugin rec {
+buildFishPlugin (finalAttrs: {
   pname = "nvm";
   version = "2.2.17";
   src = fetchFromGitHub {
     owner = "jorgebucaran";
     repo = "nvm.fish";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-BNnoP9gLQuZQt/0SOOsZaYOexNN2K7PKWT/paS0BJJY=";
   };
 
   meta = {
     description = "Node.js version manager you'll adore, crafted just for Fish";
     homepage = "https://github.com/jorgebucaran/nvm.fish";
-    changelog = "https://github.com/jorgebucaran/nvm.fish/releases/tag/${version}/CHANGELOG.md";
+    changelog = "https://github.com/jorgebucaran/nvm.fish/releases/tag/${finalAttrs.version}/CHANGELOG.md";
     downloadPage = "https://github.com/jorgebucaran/nvm.fish/releases";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pta2002 ];
   };
-}
+})
