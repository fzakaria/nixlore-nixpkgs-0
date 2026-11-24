From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actions-languageserver: 0.3.61 -> 0.3.62
Date: Tue, 24 Nov 2026 00:42:18 +0000
Message-ID: <592360.patch.30e1468b60d9@nixpkgs.nixlore.dev>
In-Reply-To: <592360@nixpkgs.nixlore.dev>
References: <592360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592360/commits/30e1468b60d9f1097291fc21865c7bf56a798caa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actions-languageserver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ac/actions-languageserver/package.nix b/pkgs/by-name/ac/actions-languageserver/package.nix
index ed9dbaa1fd75..80bb3a95beb3 100644
--- a/pkgs/by-name/ac/actions-languageserver/package.nix
+++ b/pkgs/by-name/ac/actions-languageserver/package.nix
@@ -8,14 +8,14 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "actions-languageserver";
-  version = "0.3.61";
+  version = "0.3.62";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "actions";
     repo = "languageservices";
     tag = "release-v${finalAttrs.version}";
-    hash = "sha256-hNb4QcgBYfoiaa/X4BZeahiHsF11UwdNa4d+nh8sb3M=";
+    hash = "sha256-FF8DhHxMaYG3dQmTn4fO45hJqf1ALBkrslBRcN5m+yE=";
     postFetch = ''
       ${lib.getExe npm-lockfile-fix} $out/package-lock.json
       ${lib.getExe jq} 'del(.packages[].devDependencies.["rest-api-description"])' $out/package-lock.json | ${moreutils}/bin/sponge $out/package-lock.json
@@ -25,7 +25,7 @@ buildNpmPackage (finalAttrs: {
 
   npmWorkspace = "languageserver";
 
-  npmDepsHash = "sha256-OozKfgupmOYX4LnKnPFw14sWD/yjRPk7a63hoJ4LD/Y=";
+  npmDepsHash = "sha256-4i6z4SmgVpxj+LFBUptcubiuGGYeQtzN66LP4xJpgV0=";
 
   preBuild = ''
     patchShebangs .
