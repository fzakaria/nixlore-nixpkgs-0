From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] lsof: do not set LSOF_INCLUDE
Date: Thu, 30 Jul 2026 23:36:35 +0000
Message-ID: <547587.patch.73d85b298e42@nixpkgs.nixlore.dev>
In-Reply-To: <547587@nixpkgs.nixlore.dev>
References: <547587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547587/commits/73d85b298e4278f904f7bf77cc26d3acf790cbdb
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was added over 10 years ago in
https://github.com/NixOS/nixpkgs/pull/14979
seemingly to fix non-sandboxed builds.

This does change the output.
---
 pkgs/by-name/ls/lsof/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ls/lsof/package.nix b/pkgs/by-name/ls/lsof/package.nix
index c01b2522dee2..390d39dfb044 100644
--- a/pkgs/by-name/ls/lsof/package.nix
+++ b/pkgs/by-name/ls/lsof/package.nix
@@ -61,9 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [ ncurses ];
 
-  # Stop build scripts from searching global include paths
-  env.LSOF_INCLUDE = "${lib.getInclude stdenv.cc.libc}/include";
-
   configurePhase =
     let
       toVar = name: value: "${name}=\"${value}\"";
