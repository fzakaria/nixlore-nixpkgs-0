From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests.pnpm.pnpm_11: fix binary
Date: Tue, 12 May 2026 20:23:03 +0000
Message-ID: <519536.patch.342203f13952@nixpkgs.nixlore.dev>
In-Reply-To: <519536@nixpkgs.nixlore.dev>
References: <519536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519536/commits/342203f139529d3154d819687a4c074ef6965ea0
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During refactoring, we forgot to update the lib path in the wrapper.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/test/pnpm/pnpm_11/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/test/pnpm/pnpm_11/default.nix b/pkgs/test/pnpm/pnpm_11/default.nix
index bf3ab4d4f551..fed05255ff0b 100644
--- a/pkgs/test/pnpm/pnpm_11/default.nix
+++ b/pkgs/test/pnpm/pnpm_11/default.nix
@@ -44,8 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -Dm644 -t $out/lib/pnpm-11-test dist/index.js
 
-    makeWrapper ${lib.getExe nodejs} $out/bin/pnpm11test \
-      --add-flags "$out/lib/pnpm11test"
+    makeWrapper ${lib.getExe nodejs} $out/bin/pnpm-11-test \
+      --add-flags "$out/lib/pnpm-11-test"
 
     runHook postInstall
   '';
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     license = lib.licenses.mit;
-    mainProgram = "pnpm11test";
+    mainProgram = "pnpm-11-test";
     inherit (pnpm.meta) maintainers;
   };
 })
