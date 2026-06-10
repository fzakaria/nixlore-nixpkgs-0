From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] maintainers/scripts/coverage.nix: enable src.tag checking
Date: Wed, 10 Jun 2026 00:56:24 +0000
Message-ID: <530162.patch.eb628a93bf3b@nixpkgs.nixlore.dev>
In-Reply-To: <530162@nixpkgs.nixlore.dev>
References: <530162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530162/commits/eb628a93bf3b75af58b6b6fa55235f9e7e639149
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR to support fetchSourcehut.tag incoming!

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 maintainers/scripts/coverage.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/maintainers/scripts/coverage.nix b/maintainers/scripts/coverage.nix
index 95215e539c26..f401d666761d 100644
--- a/maintainers/scripts/coverage.nix
+++ b/maintainers/scripts/coverage.nix
@@ -261,10 +261,11 @@ let
         src =
           { }
           # https://github.com/NixOS/nixpkgs/issues/325892
-          // optionalAttrs (package ? src.hash) { srihash = !(lib.hasInfix ":" package.src.hash); };
+          # checking if outputHashAlgo != null may be better here? basically the same thing tho
+          // optionalAttrs (package ? src.hash) { srihash = !(lib.hasInfix ":" package.src.hash); }
 
-        # currently fetchFromSourcehut doesn't support tag which breaks eval here
-        # // optionalAttrs (package ? src.gitRepoUrl) { tag = package.src.tag != null; };
+          # currently fetchFromSourcehut doesn't support tag which breaks eval here
+          // optionalAttrs (package ? src.gitRepoUrl) { tag = package.src.tag != null; };
 
         common = {
           # https://github.com/NixOS/nixpkgs/issues/178468
