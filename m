From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo-runner: Use stdenvNoCC instead of stdenv
Date: Tue, 31 Mar 2026 13:58:16 +0000
Message-ID: <505358.patch.b359771e1cb1@nixpkgs.nixlore.dev>
In-Reply-To: <505358@nixpkgs.nixlore.dev>
References: <505358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505358/commits/b359771e1cb1d144aeab496ab55e9ff369081c24
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C compiler and linker are not required to build, so use stdenvNoCC.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/fo/forgejo-runner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index 8254cb9694d9..9d9c04037c0e 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -1,5 +1,5 @@
 {
-  stdenv,
+  stdenvNoCC,
   lib,
   buildGoModule,
   fetchFromGitea,
@@ -42,7 +42,7 @@ let
     "TestHandler"
     "TestHandler_gcCache"
   ]
-  ++ lib.optionals stdenv.isDarwin [
+  ++ lib.optionals stdenvNoCC.isDarwin [
     # Uses docker-specific options, unsupported on Darwin
     "TestMergeJobOptions"
   ];
@@ -100,7 +100,7 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
-    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    tests = lib.optionalAttrs stdenvNoCC.hostPlatform.isLinux {
       latest = nixosTests.forgejo.sqlite3;
       lts = nixosTests.forgejo-lts.sqlite3;
     };
