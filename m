From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kubazip: specify version regex for updater
Date: Wed, 05 Aug 2026 10:53:30 +0000
Message-ID: <549490.patch.2beb980f5ba1@nixpkgs.nixlore.dev>
In-Reply-To: <549490@nixpkgs.nixlore.dev>
References: <549490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549490/commits/2beb980f5ba1d900d2687474b69f51826b5590dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/ku/kubazip/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ku/kubazip/package.nix b/pkgs/by-name/ku/kubazip/package.nix
index 3f6b34b65258..f8a19f946173 100644
--- a/pkgs/by-name/ku/kubazip/package.nix
+++ b/pkgs/by-name/ku/kubazip/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   ninja,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kubazip";
@@ -38,6 +39,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "v([0-9]+\\.[0-9]+\\.[0-9]+)"
+    ];
+  };
+
   meta = {
     description = "Portable, simple zip library written in C";
     homepage = "https://github.com/kuba--/zip";
