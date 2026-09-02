From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] fishPlugins.fish-bd: modernize
Date: Wed, 02 Sep 2026 15:52:26 +0000
Message-ID: <559194.patch.b1ffb9f0edd1@nixpkgs.nixlore.dev>
In-Reply-To: <559194@nixpkgs.nixlore.dev>
References: <559194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559194/commits/b1ffb9f0edd1dee39c0c0b9095956a7a4a772bf8
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/fish-bd.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/fish/plugins/fish-bd.nix b/pkgs/shells/fish/plugins/fish-bd.nix
index 154fc6213389..8f2ff58a5cfe 100644
--- a/pkgs/shells/fish/plugins/fish-bd.nix
+++ b/pkgs/shells/fish/plugins/fish-bd.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
   gitUpdater,
 }:
-buildFishPlugin rec {
+buildFishPlugin (finalAttrs: {
   pname = "fish-bd";
   version = "1.3.3";
 
   src = fetchFromGitHub {
     owner = "0rax";
     repo = "fish-bd";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-GeWjoakXa0t2TsMC/wpLEmsSVGhHFhBVK3v9eyQdzv0=";
   };
 
@@ -23,4 +23,4 @@ buildFishPlugin rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ anomalocaris ];
   };
-}
+})
