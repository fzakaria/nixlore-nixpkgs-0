From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] qoi: add update script
Date: Sat, 03 Jan 2026 11:39:47 +0000
Message-ID: <476559.patch.cb5ef83e1f96@nixpkgs.nixlore.dev>
In-Reply-To: <476559@nixpkgs.nixlore.dev>
References: <476559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476559/commits/cb5ef83e1f96e1987b47eb5e0a93e1c0c9bf9a28
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/qo/qoi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qo/qoi/package.nix b/pkgs/by-name/qo/qoi/package.nix
index 9a8453a4d6d3..95192bdd450b 100644
--- a/pkgs/by-name/qo/qoi/package.nix
+++ b/pkgs/by-name/qo/qoi/package.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   lib,
   libpng,
+  nix-update-script,
   stb,
   stdenv,
   testers,
@@ -44,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
   };
 
   meta = {
