From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/85] nix: use our own custom fork again
Date: Sun, 24 May 2026 16:40:49 +0000
Message-ID: <523674.patch.27053ae2945e@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/27053ae2945efa9b53584cb446fcdf5fecbe225c
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index f01ccee39e42..5782439c3f75 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -217,20 +217,20 @@ lib.makeExtensible (
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_git";
           src = fetchFromGitHub {
-            owner = "NixOS";
-            repo = "nix";
-            rev = "53ab7375a110825814837005aaf5a256edea6eae";
-            hash = "sha256-ILPe+2GSPjmsZvEegUh0lJ1yWSsQnU1eJvfvIdJ8ins=";
+            owner = "mkg20001";
+            repo = "nix-1";
+            rev = "c65675dfb12e4e5cf8df1606b52c841435255793";
+            hash = "sha256-JslapBqX0eYqTkmDpX5WPyD8ETjHwXb7IAXr9kU5Fbo=";
           };
         }).appendPatches
           patches_common;
 
       git = addTests "git" self.nixComponents_git.nix-everything;
 
-      latest = self.nix_2_34;
+      latest = self.git;
 
       # Read ./README.md before bumping a major release
-      stable = addFallbackPathsCheck self.nix_2_34;
+      stable = self.git;
     }
     // lib.optionalAttrs config.allowAliases (
       lib.listToAttrs (
