From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.21.3 -> 1.22.0
Date: Tue, 09 Sep 2025 15:28:43 +0000
Message-ID: <441067.c3271237141@nixpkgs.nixlore.dev>
In-Reply-To: <441067@nixpkgs.nixlore.dev>
References: <441067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441067#issuecomment-3271237141
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with this the custom update script is no longer needed

```patch
diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index 628163d597d3..98ebf26eb7ca 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -10,6 +10,7 @@
   esbuild,
   brotli,
   zstd,
+  nix-update-script,
 }:

 buildGoModule (finalAttrs: {
@@ -76,7 +77,7 @@ buildGoModule (finalAttrs: {

   passthru = {
     tests = { inherit (nixosTests) anubis; };
-    updateScript = ./update.sh;
+    updateScript = nix-update-script { extraArgs = [ "--version-regex=^v(\\d+\\.\\d+\\.\\d+)$" ]; };
   };

   meta = {
diff --git a/pkgs/by-name/an/anubis/update.sh b/pkgs/by-name/an/anubis/update.sh
deleted file mode 100755
index fa62b90b82cc..000000000000
--- a/pkgs/by-name/an/anubis/update.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-update
-
-set -euo pipefail
-
-nix-update anubis --src-only --version-regex='^v(\d+\.\d+\.\d+)$'
-nix-update anubis.xess --version=skip
-nix-update anubis --version=skip
```
