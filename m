From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrangler: 4.156.0 -> 4.168.0
Date: Sun, 29 Nov 2026 03:04:56 +0000
Message-ID: <594856.patch.1fc1d247317a@nixpkgs.nixlore.dev>
In-Reply-To: <594856@nixpkgs.nixlore.dev>
References: <594856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594856/commits/1fc1d247317a7ca98713ba2de617199fba8b09a4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7f242d203890768cc05e4ea7313a9a13b7861525)
---
 pkgs/by-name/wr/wrangler/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
index e583c6ac2445..42de1b8db122 100644
--- a/pkgs/by-name/wr/wrangler/package.nix
+++ b/pkgs/by-name/wr/wrangler/package.nix
@@ -20,13 +20,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wrangler";
-  version = "4.156.0";
+  version = "4.168.0";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "workers-sdk";
     rev = "wrangler@${finalAttrs.version}";
-    hash = "sha256-3OtDhmqUQi2JZmhI9vYPrfUJyNRCBr09JHX4XDjD6p4=";
+    hash = "sha256-h3HJ28PebJda8L1iYyfB4y32HT5Wjq+9gWOD2Low95g=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -38,11 +38,14 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-AjBctwxvV00aCKXU5B7nEPkQjI+J3lWTXKbDA//Tx1U=";
+    hash = "sha256-y9vVWvFR/K0LUnpDb4V3sip1LKZC7oroTeclJYAODLE=";
   };
   # pnpm packageManager version in workers-sdk root package.json may not match nixpkgs
   postPatch = ''
     jq 'del(.packageManager)' package.json | sponge package.json
+    # Wrangler doesn't use kerberos
+    substituteInPlace pnpm-workspace.yaml \
+      --replace-fail "kerberos: true" "kerberos: false"
   '';
 
   passthru.updateScript = nix-update-script {
