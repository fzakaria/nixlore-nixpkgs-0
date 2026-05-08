From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pihole-ftl: cleanup
Date: Fri, 08 May 2026 15:58:49 +0000
Message-ID: <518117.patch.e7fd76c32fff@nixpkgs.nixlore.dev>
In-Reply-To: <518117@nixpkgs.nixlore.dev>
References: <518117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518117/commits/e7fd76c32fff3cf6b0efb7cf1f6a5931e7c1de14
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd869b7f02b06b04a8bc8f1f4f3a96f7ef17b600)
---
 pkgs/by-name/pi/pihole-ftl/package.nix | 32 +++++++++++++++-----------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
index a9f75b62eadd..8cc21edf6fda 100644
--- a/pkgs/by-name/pi/pihole-ftl/package.nix
+++ b/pkgs/by-name/pi/pihole-ftl/package.nix
@@ -1,16 +1,18 @@
 {
-  lib,
-  stdenv,
-  nixosTests,
-  fetchFromGitHub,
   cmake,
+  fetchFromGitHub,
   gmp,
+  lib,
   libidn2,
   libunistring,
   mbedtls,
   ncurses,
   nettle,
+  nix-update-script,
+  nixosTests,
   readline,
+  stdenv,
+  versionCheckHook,
   xxd,
 }:
 
@@ -46,14 +48,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/version.c.in \
-      --replace-quiet "@GIT_VERSION@" "v${finalAttrs.version}" \
-      --replace-quiet "@GIT_DATE@" "1970-01-01" \
-      --replace-quiet "@GIT_BRANCH@" "master" \
-      --replace-quiet "@GIT_TAG@" "v${finalAttrs.version}" \
-      --replace-quiet "@GIT_HASH@" "builtfromreleasetarball"
+      --replace-fail "@GIT_VERSION@" "v${finalAttrs.version}" \
+      --replace-fail "@GIT_DATE@" "1970-01-01" \
+      --replace-fail "@GIT_BRANCH@" "master" \
+      --replace-fail "@GIT_TAG@" "v${finalAttrs.version}" \
+      --replace-fail "@GIT_HASH@" "builtfromreleasetarball"
 
-    # Remove hard-coded absolute path to the pihole script, rely on it being provided by $PATH
-    # Use execvp instead of execv so PATH is followed
+    # Remove hard-coded absolute path to the pihole script, rely on it
+    # being provided by $PATH.  Use execvp instead of execv so PATH is
+    # followed.
     substituteInPlace src/api/action.c \
       --replace-fail "/usr/local/bin/pihole" "pihole" \
       --replace-fail "execv" "execvp"
@@ -62,17 +65,20 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm 555 -t $out/bin pihole-FTL
+    install -D pihole-FTL $out/bin/${finalAttrs.meta.mainProgram}
 
     runHook postInstall
   '';
 
   passthru = {
     settingsTemplate = ./pihole.toml;
-
     tests = nixosTests.pihole-ftl;
+    updateScript = nix-update-script { };
   };
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Pi-hole FTL engine";
     homepage = "https://github.com/pi-hole/FTL";
