From: "Janez Podhostnik" <janez.podhostnik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] whosthere: un-skip tests
Date: Sat, 21 Feb 2026 12:54:41 +0000
Message-ID: <492762.patch.fe5e3b0304d1@nixpkgs.nixlore.dev>
In-Reply-To: <492762@nixpkgs.nixlore.dev>
References: <492762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492762/commits/fe5e3b0304d1b363d13b7bfba2e8ec7a6036af27
X-GitHub-Login: janezpodhostnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whosthere/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/wh/whosthere/package.nix b/pkgs/by-name/wh/whosthere/package.nix
index 1555abe0b225..e47c50f7af48 100644
--- a/pkgs/by-name/wh/whosthere/package.nix
+++ b/pkgs/by-name/wh/whosthere/package.nix
@@ -31,16 +31,6 @@ buildGoModule (finalAttrs: {
     "main.versionStr=${finalAttrs.version}"
   ];
 
-  checkFlags =
-    let
-      # Skip tests that require filesystem access
-      skippedTests = [
-        "TestResolveLogPath"
-        "TestStateDir"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
-
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd whosthere \
       --bash <("$out/bin/whosthere" completion bash) \
