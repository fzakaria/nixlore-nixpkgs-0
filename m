From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mawk: fix `passthru.tests`, relax hardening options
Date: Sat, 18 Jul 2026 16:05:20 +0000
Message-ID: <543262.patch.4fde01ec781a@nixpkgs.nixlore.dev>
In-Reply-To: <543262@nixpkgs.nixlore.dev>
References: <543262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543262/commits/4fde01ec781a89f51964f9eed2fc8f07322f3659
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A mawk.passthru.tests` was previously failing:
> error: builder for '/nix/store/gc20k2mizdw3aacda6nqwyvi7kqzn1dh-mawk-1.3.4-20240819-test-version.drv' failed with exit code 1;
>        last 2 log lines:
>        > mawk -W version returned a non-zero exit code.
>        > *** buffer overflow detected ***: terminated

the `mawk` binary was unusable; would crash on *any* invocation.

context: <https://github.com/NixOS/nixpkgs/pull/533402#issuecomment-4960077454>
(cherry picked from commit aa630e7f14c8e98a819e9f38f0ca6f6c4a19eb93)
---
 pkgs/by-name/ma/mawk/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/mawk/package.nix b/pkgs/by-name/ma/mawk/package.nix
index 7de0684d118c..249c58deaba8 100644
--- a/pkgs/by-name/ma/mawk/package.nix
+++ b/pkgs/by-name/ma/mawk/package.nix
@@ -21,10 +21,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
+  hardeningDisable = [
+    "strictflexarrays1"
+  ];
+
   passthru = {
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
       command = "mawk -W version";
+      version = lib.replaceString "-" " " finalAttrs.version;
     };
     updateScript = directoryListingUpdater {
       inherit (finalAttrs) pname version;
