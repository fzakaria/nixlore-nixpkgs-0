From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimal-bootstrap.bash: disable installing loadable builtins
Date: Sat, 29 Aug 2026 17:45:08 +0000
Message-ID: <557756.patch.d4cfac4c238c@nixpkgs.nixlore.dev>
In-Reply-To: <557756@nixpkgs.nixlore.dev>
References: <557756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557756/commits/d4cfac4c238ccb9f2cf650a1a6d46e8870f1d16f
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`make install` builds and attempts to install the example loadable
builtins, which fails because they don't link under tcc.

The inner install runs as a sub-make with errors ignored, so this fails
partway through without failing the derivation.

If NIX_BUILD_CORES != 1, this fails non-deterministically resulting in
a different set of empty directories in $out depending on when it fails,
breaking reproducibility.
---
 pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
index 9e7a2ceebd20..eb62b5df2a29 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
@@ -128,6 +128,6 @@ bootBash.runCommand "${pname}-${version}"
     make -j $NIX_BUILD_CORES SHELL=bash
 
     # Install
-    make -j $NIX_BUILD_CORES install
+    make -j $NIX_BUILD_CORES install SHOBJ_STATUS=unsupported
     ln -s bash $out/bin/sh
   ''
