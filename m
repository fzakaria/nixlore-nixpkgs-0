From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] anytype: fix build by pinning to nodejs_22
Date: Sat, 21 Mar 2026 16:11:07 +0000
Message-ID: <501978.patch.bed5a0f51614@nixpkgs.nixlore.dev>
In-Reply-To: <501978@nixpkgs.nixlore.dev>
References: <501978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501978/commits/bed5a0f5161421991ae6052fcd776d0a342360df
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/474535.

(cherry picked from commit 478ecd0c1c37064ba6b1d2cfd053fd4323807ccc)
---
 pkgs/by-name/an/anytype/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index 8f29d6c41447..5841da25a4e9 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   buildNpmPackage,
+  nodejs_22,
   pkg-config,
   anytype-heart,
   libsecret,
@@ -32,6 +33,9 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-GIGqaB7GeLDtxr8rV19o/nBqIlkjlLF/pR/mwGSogQE=";
 
+  # npm dependency install fails with nodejs_24: https://github.com/NixOS/nixpkgs/issues/474535
+  nodejs = nodejs_22;
+
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
   };
