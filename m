From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] coc-spell-checker: 1.3.2-unstable-2022-12-18 -> 0-unstable-2022-12-19
Date: Mon, 24 Nov 2025 23:34:16 +0000
Message-ID: <464741.patch.1fcdfff6599f@nixpkgs.nixlore.dev>
In-Reply-To: <464741@nixpkgs.nixlore.dev>
References: <464741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464741/commits/1fcdfff6599f6045a74d241dcd260914d25d975b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update and add updateScript
---
 pkgs/by-name/co/coc-spell-checker/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coc-spell-checker/package.nix b/pkgs/by-name/co/coc-spell-checker/package.nix
index afb716ce7d1c..3e30d6ea3720 100644
--- a/pkgs/by-name/co/coc-spell-checker/package.nix
+++ b/pkgs/by-name/co/coc-spell-checker/package.nix
@@ -7,10 +7,11 @@
   yarnBuildHook,
   yarnInstallHook,
   nodejs,
+  nix-update-script,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "coc-spell-checker";
-  version = "1.3.2-unstable-2022-12-18";
+  version = "0-unstable-2022-12-19";
 
   src = fetchFromGitHub {
     owner = "iamcco";
@@ -34,6 +35,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   NODE_OPTIONS = "--openssl-legacy-provider";
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Basic spell checker that works well with camelCase code for (Neo)vim";
     homepage = "https://github.com/iamcco/coc-spell-checker";
