From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rstudio: fix build
Date: Fri, 13 Nov 2026 08:11:47 +0000
Message-ID: <587554.patch.81d024b6377f@nixpkgs.nixlore.dev>
In-Reply-To: <587554@nixpkgs.nixlore.dev>
References: <587554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587554/commits/81d024b6377fefdea482ee32b9911510b3512a07
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref. https://hydra.nixos.org/build/353194454:
```
node_modules/@swc/helpers/scripts/generator.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash"
node_modules/speech-rule-engine/bin/sre: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/d8354ij82yyprha74a5r7y2rbj01cik9-nodejs-22.23.5/bin/node"
finished yarnConfigHook
/build/source
ln: failed to create symbolic link 'dependencies/dictionaries/en_AU.aff': File exists
```

ZHF: #584347
---
 pkgs/by-name/rs/rstudio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
index b25fb99f8fb3..2b8a95fa5282 100644
--- a/pkgs/by-name/rs/rstudio/package.nix
+++ b/pkgs/by-name/rs/rstudio/package.nix
@@ -311,7 +311,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir dependencies/dictionaries
     for dict in ${builtins.concatStringsSep " " dictionaries}; do
       for i in "$dict/share/hunspell/"*; do
-        ln -s $i dependencies/dictionaries/
+        test -f dependencies/dictionaries/$(basename $i) || ln -s $i dependencies/dictionaries/
       done
     done
 
