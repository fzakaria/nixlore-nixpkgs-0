From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fishPlugins.pisces: convert to `finalAttrs` pattern
Date: Mon, 29 Jun 2026 10:20:00 +0000
Message-ID: <536604.patch.55705eabb0a8@nixpkgs.nixlore.dev>
In-Reply-To: <536604@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604/commits/55705eabb0a8f05ed92e58ff0ac07c3ddb9a2114
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/pisces.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/shells/fish/plugins/pisces.nix b/pkgs/shells/fish/plugins/pisces.nix
index cd768233ae3b..f94e7922daf2 100644
--- a/pkgs/shells/fish/plugins/pisces.nix
+++ b/pkgs/shells/fish/plugins/pisces.nix
@@ -3,15 +3,14 @@
   buildFishPlugin,
   fetchFromGitHub,
 }:
-
-buildFishPlugin rec {
+buildFishPlugin (finalAttrs: {
   pname = "pisces";
   version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "laughedelic";
     repo = "pisces";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Oou2IeNNAqR00ZT3bss/DbhrJjGeMsn9dBBYhgdafBw=";
   };
 
@@ -21,4 +20,4 @@ buildFishPlugin rec {
     license = lib.licenses.lgpl3;
     maintainers = with lib.maintainers; [ vanilla ];
   };
-}
+})
