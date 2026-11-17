From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] anyk: run python with -P
Date: Tue, 17 Nov 2026 18:55:53 +0000
Message-ID: <589612.patch.68b1d6d71e24@nixpkgs.nixlore.dev>
In-Reply-To: <589612@nixpkgs.nixlore.dev>
References: <589612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589612/commits/68b1d6d71e24fa6dbf9273b4a1c04669f835924d
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python puts the directory of the script at the front of sys.path.
The script is a file at the root of the store, so sys.path[0] is /nix/store.
The first import then lists all of /nix/store.
In some sandboxes, that listing takes many minutes.
The -P flag tells Python not to add the script directory to sys.path.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/an/anyk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anyk/package.nix b/pkgs/by-name/an/anyk/package.nix
index 637860ed31ac..9b24be850c45 100644
--- a/pkgs/by-name/an/anyk/package.nix
+++ b/pkgs/by-name/an/anyk/package.nix
@@ -55,7 +55,7 @@ let
         cd $out
         unzip ${src}/application/abevjava.jar \
           hu/piller/enykp/niszws/ClientStubBuilder.class
-        shopt -s globstar; ${python3}/bin/python ${./patch_paths.py} **/*.class
+        shopt -s globstar; ${python3}/bin/python -P ${./patch_paths.py} **/*.class
       '';
 
   # This script can be used to run template installation jars (or use the Szervíz -> Telepítés menu)
