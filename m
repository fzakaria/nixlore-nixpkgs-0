From: "Tobiasz Laskowski" <tobil4sk@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.luv: clean up autotool file patching
Date: Thu, 26 Mar 2026 01:18:11 +0000
Message-ID: <503553.patch.5d7f24d5155a@nixpkgs.nixlore.dev>
In-Reply-To: <503553@nixpkgs.nixlore.dev>
References: <503553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503553/commits/5d7f24d5155a30f7b60d88f84c31a047887f1504
X-GitHub-Login: tobil4sk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Files named configure are already patched automatically:
97c43828fb7e016b4ee8fe434bc4d5e0b8a8b4be. We only need to worry about
ltmain.sh now.

Since we no longer have to worry about the missing substitution in
configure, we can use --replace-fail instead of --replace which avoids
the deprecation warning.
---
 pkgs/development/ocaml-modules/luv/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
index bfa6774d0575..193edadb4b09 100644
--- a/pkgs/development/ocaml-modules/luv/default.nix
+++ b/pkgs/development/ocaml-modules/luv/default.nix
@@ -26,9 +26,7 @@ let
       patches = lib.optional (lib.versionOlder version "0.5.14") ./incompatible-pointer-type-fix.diff;
 
       postConfigure = ''
-        for f in src/c/vendor/configure/{ltmain.sh,configure}; do
-          substituteInPlace "$f" --replace /usr/bin/file file
-        done
+        substituteInPlace "src/c/vendor/configure/ltmain.sh" --replace-fail /usr/bin/file file
       '';
 
       nativeBuildInputs = [ file ];
