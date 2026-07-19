From: "Cyril Dettling" <cyril.dettling@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] aeroflare: apply review suggestion for passthru.tests.version
Date: Sun, 19 Jul 2026 18:01:36 +0000
Message-ID: <543567.patch.c9e7d7cf6696@nixpkgs.nixlore.dev>
In-Reply-To: <543567@nixpkgs.nixlore.dev>
References: <543567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543567/commits/c9e7d7cf6696b5bf867e4204b1450a3d2b577178
X-GitHub-Login: ItzEmoji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Horu <73709188+HigherOrderLogic@users.noreply.github.com>
---
 pkgs/by-name/ae/aeroflare/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/ae/aeroflare/package.nix b/pkgs/by-name/ae/aeroflare/package.nix
index 896569d4cfca..f7e9f8f6f312 100644
--- a/pkgs/by-name/ae/aeroflare/package.nix
+++ b/pkgs/by-name/ae/aeroflare/package.nix
@@ -29,11 +29,7 @@ buildGoModule (finalAttrs: {
     "cmd/aeroflare"
     "cmd/aeroflare-ci"
   ];
-  passthru.tests.version = pkgs.runCommand "aeroflare-version" { } ''
-    ${finalAttrs.finalPackage}/bin/aeroflare version \
-      | grep "^aeroflare version ${finalAttrs.version}$"
-    touch "$out"
-  '';
+  versionCheckProgramArg = "version";
 
   meta = with lib; {
     description = "The OCI-based Nix-Binary-Cache written in Go";
