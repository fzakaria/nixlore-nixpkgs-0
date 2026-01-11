From: "ryoppippi" <1560508+ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] git-wt: use finalAttrs pattern
Date: Sun, 11 Jan 2026 18:06:55 +0000
Message-ID: <479107.patch.0bfffc86ab56@nixpkgs.nixlore.dev>
In-Reply-To: <479107@nixpkgs.nixlore.dev>
References: <479107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479107/commits/0bfffc86ab569db621da73fa0a202d62ea6ee087
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-wt/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/git-wt/package.nix b/pkgs/by-name/gi/git-wt/package.nix
index 194a4d66eadc..1db351f16dc7 100644
--- a/pkgs/by-name/gi/git-wt/package.nix
+++ b/pkgs/by-name/gi/git-wt/package.nix
@@ -5,14 +5,14 @@
   git,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "git-wt";
   version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "k1LoW";
     repo = "git-wt";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-poAKWBKvTOCIuBrDMm9S1TaYqsK5HweybTNO+p0FBfk=";
   };
 
@@ -23,15 +23,15 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/k1LoW/git-wt/version.Version=v${version}"
+    "-X github.com/k1LoW/git-wt/version.Version=v${finalAttrs.version}"
   ];
 
   meta = {
     description = "Git subcommand that makes git worktree simple";
     homepage = "https://github.com/k1LoW/git-wt";
-    changelog = "https://github.com/k1LoW/git-wt/releases/tag/v${version}";
+    changelog = "https://github.com/k1LoW/git-wt/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ryoppippi ];
     mainProgram = "git-wt";
   };
-}
+})
