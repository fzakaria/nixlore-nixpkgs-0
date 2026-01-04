From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librechat: fix build by pinning to nodejs_22
Date: Sun, 04 Jan 2026 00:28:42 +0000
Message-ID: <476747.patch.6053c7b4fa7c@nixpkgs.nixlore.dev>
In-Reply-To: <476747@nixpkgs.nixlore.dev>
References: <476747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476747/commits/6053c7b4fa7c23b73ca75fa41d698457f31ae447
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/474535.

Fixes https://hydra.nixos.org/build/317530440.
---
 pkgs/by-name/li/librechat/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
index bde68f2fa1db..f29974398304 100644
--- a/pkgs/by-name/li/librechat/package.nix
+++ b/pkgs/by-name/li/librechat/package.nix
@@ -3,6 +3,7 @@
   buildNpmPackage,
   fetchNpmDeps,
   fetchFromGitHub,
+  nodejs_22,
   pkg-config,
   node-gyp,
   vips,
@@ -52,6 +53,9 @@ buildNpmPackage rec {
     patches = [ ./0004-fix-deps-v080.patch ];
   };
 
+  # npm dependency install fails with nodejs_24: https://github.com/NixOS/nixpkgs/issues/474535
+  nodejs = nodejs_22;
+
   nativeBuildInputs = [
     pkg-config
     node-gyp
