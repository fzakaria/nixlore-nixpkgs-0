From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nhost-cli: 1.42.1 -> 1.52.0
Date: Thu, 15 Oct 2026 06:06:38 +0000
Message-ID: <574266.patch.e991f135b6a5@nixpkgs.nixlore.dev>
In-Reply-To: <574266@nixpkgs.nixlore.dev>
References: <574266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574266/commits/e991f135b6a5eecb029750edbe9ffdb69d6bd7df
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nhost-cli/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/nh/nhost-cli/package.nix b/pkgs/by-name/nh/nhost-cli/package.nix
index 48e150b3f065..8dd2ccfd9055 100644
--- a/pkgs/by-name/nh/nhost-cli/package.nix
+++ b/pkgs/by-name/nh/nhost-cli/package.nix
@@ -1,22 +1,22 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   versionCheckHook,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "nhost-cli";
-  version = "1.42.1";
+  version = "1.52.0";
 
   src = fetchFromGitHub {
     owner = "nhost";
     repo = "nhost";
     tag = "cli@${finalAttrs.version}";
-    hash = "sha256-n61YgU1/Ad1NMZr/1/jnmuZpN8PemPUW/gomf+ETvRw=";
+    hash = "sha256-QcUvPtByLlMbxoR6HqxsEmyETXnlyiAg7ukyya4IdAA=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/cli";
+  subPackages = [ "cli" ];
 
   vendorHash = null;
 
@@ -29,9 +29,6 @@ buildGoModule (finalAttrs: {
     mv $out/bin/cli $out/bin/nhost
   '';
 
-  # require network access
-  checkFlags = [ "-skip=^TestMakeJSONRequest$" ];
-
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
