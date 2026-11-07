From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rattler-build: add missing system dependencies
Date: Sat, 07 Nov 2026 14:58:12 +0000
Message-ID: <584525.patch.06e047f7d278@nixpkgs.nixlore.dev>
In-Reply-To: <584525@nixpkgs.nixlore.dev>
References: <584525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584525/commits/06e047f7d278193057c067015318e7521e9f0596
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rattler-build/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ra/rattler-build/package.nix b/pkgs/by-name/ra/rattler-build/package.nix
index 42df5ccc15bf..aa64bd13a465 100644
--- a/pkgs/by-name/ra/rattler-build/package.nix
+++ b/pkgs/by-name/ra/rattler-build/package.nix
@@ -4,7 +4,9 @@
   fetchFromGitHub,
   rustPlatform,
 
+  aws-lc,
   openssl,
+  zstd,
   pkg-config,
   installShellFiles,
   buildPackages,
@@ -28,7 +30,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doCheck = false; # test requires network access
 
   buildInputs = [
+    aws-lc
     openssl
+    zstd
   ];
 
   nativeBuildInputs = [
