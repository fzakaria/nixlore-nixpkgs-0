From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vitejs: add updateScript
Date: Sat, 05 Dec 2026 18:03:12 +0000
Message-ID: <598049.patch.b1697d4b530b@nixpkgs.nixlore.dev>
In-Reply-To: <598049@nixpkgs.nixlore.dev>
References: <598049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598049/commits/b1697d4b530b58c6a2d8b42dbec52671c5735798
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/vi/vitejs/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/vi/vitejs/package.nix b/pkgs/by-name/vi/vitejs/package.nix
index 26c19112bcea..c663d4527969 100644
--- a/pkgs/by-name/vi/vitejs/package.nix
+++ b/pkgs/by-name/vi/vitejs/package.nix
@@ -7,6 +7,7 @@
   makeWrapper,
   pnpmConfigHook,
   fetchPnpmDeps,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -61,6 +62,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
   meta = {
     description = "Frontend tooling for NodeJS";
     homepage = "https://github.com/vitejs/vite";
