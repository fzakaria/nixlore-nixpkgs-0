From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ghostfolio: 3.2.0 -> 3.3.0
Date: Wed, 13 May 2026 14:07:02 +0000
Message-ID: <519800.patch.0487571275fd@nixpkgs.nixlore.dev>
In-Reply-To: <519800@nixpkgs.nixlore.dev>
References: <519800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519800/commits/0487571275fd4fc52c7483bdbb5e5b8dcc2c15e6
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostfolio/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghostfolio/package.nix b/pkgs/by-name/gh/ghostfolio/package.nix
index 9a4aa2f0f529..04d19f30a190 100644
--- a/pkgs/by-name/gh/ghostfolio/package.nix
+++ b/pkgs/by-name/gh/ghostfolio/package.nix
@@ -12,13 +12,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "ghostfolio";
-  version = "3.2.0";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "ghostfolio";
     repo = "ghostfolio";
     tag = finalAttrs.version;
-    hash = "sha256-KmjGHiuPbXxJ9IkTA8PtjeNfhSyZnqdEp5yn8ypdM2g=";
+    hash = "sha256-74CqCDyLrn3//FiTfo6xR5jLyo4jU+daBF9ES/uQE3E=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
     '';
   };
 
-  npmDepsHash = "sha256-YLS1tT15bj9WF9xzOn9UhXIA7Qe0FcQgfOQFSntPYm4=";
+  npmDepsHash = "sha256-klWmB6LYf6h1WPi3AasDrdVdaPCyb5ePWuO9zqMcXys=";
 
   postPatch = ''
     substituteInPlace replace.build.mjs \
@@ -37,6 +37,8 @@ buildNpmPackage (finalAttrs: {
     substituteInPlace prisma/seed.mts \
       --replace-fail "import { PrismaClient } from '@prisma/client';" \
         "import prismaClientPkg from '@prisma/client'; const { PrismaClient } = prismaClientPkg;"
+    # storybook output is not used, skip it
+    substituteInPlace package.json --replace-fail "nx run ui:build-storybook" "true"
   '';
 
   nativeBuildInputs = [
