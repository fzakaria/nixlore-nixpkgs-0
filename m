From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-igitt: use function instead of variable
Date: Sat, 06 Dec 2025 17:55:09 +0000
Message-ID: <468484.patch.84e129835ea9@nixpkgs.nixlore.dev>
In-Reply-To: <468484@nixpkgs.nixlore.dev>
References: <468484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468484/commits/84e129835ea9b0105fa02dbdb695e7fe29ac19a2
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-igitt/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/git-igitt/package.nix b/pkgs/by-name/gi/git-igitt/package.nix
index 8d6ff7a8a30d..8caaeb4fd809 100644
--- a/pkgs/by-name/gi/git-igitt/package.nix
+++ b/pkgs/by-name/gi/git-igitt/package.nix
@@ -9,17 +9,14 @@
   nix-update-script,
 }:
 
-let
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-igitt";
   version = "0.1.18";
-in
-rustPlatform.buildRustPackage {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "mlange-42";
     repo = "git-igitt";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-JXEWnekL9Mtw0S3rI5aeO1HB9kJ7bRJDJ6EJ4ATlFeQ=";
   };
 
@@ -47,4 +44,4 @@ rustPlatform.buildRustPackage {
     maintainers = [ lib.maintainers.pinage404 ];
     mainProgram = "git-igitt";
   };
-}
+})
