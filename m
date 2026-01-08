From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bruno-cli: fix build by pinning to nodejs_22
Date: Thu, 08 Jan 2026 19:52:01 +0000
Message-ID: <478180.patch.c7e7258b4c3c@nixpkgs.nixlore.dev>
In-Reply-To: <478180@nixpkgs.nixlore.dev>
References: <478180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478180/commits/c7e7258b4c3c39483bf89c0b13a9cbed23835529
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/474535.
---
 pkgs/by-name/br/bruno-cli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
index 811fb768f17d..23beb4d13911 100644
--- a/pkgs/by-name/br/bruno-cli/package.nix
+++ b/pkgs/by-name/br/bruno-cli/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   clang_20,
   buildNpmPackage,
+  nodejs_22,
   bruno,
   pkg-config,
   pango,
@@ -21,6 +22,9 @@ buildNpmPackage {
   # to keep them in sync with easier maintenance
   inherit (bruno) version src npmDepsHash;
 
+  # npm dependency install fails with nodejs_24: https://github.com/NixOS/nixpkgs/issues/474535
+  nodejs = nodejs_22;
+
   npmWorkspace = "packages/bruno-cli";
   npmFlags = [ "--legacy-peer-deps" ];
 
