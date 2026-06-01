From: "Ronan-Alexandre Cherrueau" <RonanCherrueau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aspellWithDicts: fix data-dir path
Date: Mon, 01 Jun 2026 15:48:41 +0000
Message-ID: <526759.patch.eb615601bbe8@nixpkgs.nixlore.dev>
In-Reply-To: <526759@nixpkgs.nixlore.dev>
References: <526759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526759/commits/eb615601bbe83c843cad9aab240163dbde0ded10
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 52a23a9 the configuration `data-dir $out/share/aspell` was
introduced to make sure that `aspell --lang=<LANG> create
master ...` finds the LANG.dat file. However, the correct location
for language data files is $out/lib/aspell.  This confusion also
broke filter discovery as described in #476684.

This commit fixes the location of language data files.

Note: `aspell --lang=<LANG> create master ...` will fail if the
dictionary has not been installed in the environment via
`aspellWithDicts (dict: [ dict.<LANG> ])` which is expected.

Fixes #476684

(cherry picked from commit e7dd5593e843446a1daea0b730ba71fa58733be7)
---
 pkgs/development/libraries/aspell/aspell-with-dicts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/aspell/aspell-with-dicts.nix b/pkgs/development/libraries/aspell/aspell-with-dicts.nix
index 16afeade6cd9..eaec588d12a5 100644
--- a/pkgs/development/libraries/aspell/aspell-with-dicts.nix
+++ b/pkgs/development/libraries/aspell/aspell-with-dicts.nix
@@ -30,7 +30,7 @@ buildEnv {
     pushd "${aspell}/bin"
     for prg in *; do
       if [ -f "$prg" ]; then
-        makeWrapper "${aspell}/bin/$prg" "$out/bin/$prg" --set ASPELL_CONF "dict-dir $out/lib/aspell; data-dir $out/share/aspell"
+        makeWrapper "${aspell}/bin/$prg" "$out/bin/$prg" --set ASPELL_CONF "dict-dir $out/lib/aspell; data-dir $out/lib/aspell"
       fi
     done
     popd
