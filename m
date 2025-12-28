From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] concurrently: add update script
Date: Sun, 28 Dec 2025 14:02:24 +0000
Message-ID: <474809.patch.8d30993928e7@nixpkgs.nixlore.dev>
In-Reply-To: <474809@nixpkgs.nixlore.dev>
References: <474809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474809/commits/8d30993928e7fafb44f0377103bc73788632bcbe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f2c74c8336d75cfbb251063a0aec6eb917d0dfda)
---
 pkgs/by-name/co/concurrently/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/concurrently/package.nix b/pkgs/by-name/co/concurrently/package.nix
index 52c56d9cfe34..90f29f095e35 100644
--- a/pkgs/by-name/co/concurrently/package.nix
+++ b/pkgs/by-name/co/concurrently/package.nix
@@ -8,6 +8,7 @@
   pnpm_8,
   fetchPnpmDeps,
   pnpmConfigHook,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "concurrently";
@@ -67,6 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/open-cli-tools/concurrently/releases/tag/v${finalAttrs.version}";
     description = "Run commands concurrently";
