From: "Giulio Cocconi" <coccogiulio8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yosys: fix `yosys-config` shebang
Date: Wed, 02 Sep 2026 09:24:02 +0000
Message-ID: <559059.patch.21e8b9e814e0@nixpkgs.nixlore.dev>
In-Reply-To: <559059@nixpkgs.nixlore.dev>
References: <559059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559059/commits/21e8b9e814e0f34659e32fa5d8b5bb197fa1bc43
X-GitHub-Login: GiulioCocconi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`yosys-config` was using an `/usr/bin/env` shebang causing failures.
This commit adds a `patchShebangs` to it.
---
 pkgs/by-name/yo/yosys/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index 022bf7b7b574..01fc409e9b97 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    patchShebangs tests
+    patchShebangs tests ./misc/yosys-config.in
     substituteInPlace tests/aiger/generate_mk.py \
       --replace-fail 'SHELL := /usr/bin/env bash' 'SHELL := ${stdenv.shell}'
   ''
