From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fishPlugins.pure: add update script
Date: Thu, 03 Sep 2026 07:49:25 +0000
Message-ID: <559418.patch.84f4425e3686@nixpkgs.nixlore.dev>
In-Reply-To: <559418@nixpkgs.nixlore.dev>
References: <559418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559418/commits/84f4425e36864b9ee9318ea57272bdac46dcd96b
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/pure.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/shells/fish/plugins/pure.nix b/pkgs/shells/fish/plugins/pure.nix
index 791d23d5279d..71e1d46c0740 100644
--- a/pkgs/shells/fish/plugins/pure.nix
+++ b/pkgs/shells/fish/plugins/pure.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   git,
   fishtape_3,
+  nix-update-script,
 }:
 buildFishPlugin (finalAttrs: {
   pname = "pure";
@@ -25,6 +26,8 @@ buildFishPlugin (finalAttrs: {
     fishtape tests/*.test.fish
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Pretty, minimal and fast Fish prompt, ported from zsh";
     homepage = "https://github.com/pure-fish/pure";
