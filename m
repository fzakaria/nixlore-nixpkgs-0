From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idris: add deprecation notice for 26.11
Date: Wed, 25 Nov 2026 10:54:12 +0000
Message-ID: <592984.patch.adb9b3284029@nixpkgs.nixlore.dev>
In-Reply-To: <592984@nixpkgs.nixlore.dev>
References: <592984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592984/commits/adb9b32840294bec790b0d42f8a86f25e16e9302
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plan would be to remove idris sometime after branch off (maybe when we
can fully remove packages from hackage-packages.nix).

The Haskell idris implementation has been archived a bit over a year ago
and I  would like  to avoid  maintaining a  fork ourselves.  idris2 (the
scheme implemantion) is not the same language, but it probably makes
sense for users to migrate anyways, even though it's a shame we can't
keep providing compilers for both languages.

(cherry picked from commit 7e4da0abc64eb087c08b472d30cf021881362ccd)
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 35a18d2fe08f..cffc8d3de758 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1248,6 +1248,9 @@ with haskellLib;
         ./patches/idris-Setup-symbolic-paths.patch
       ]
     ))
+    (lib.warnIf (pkgs.config.allowAliases or false)
+      "'idris' is unmaintained upstream and will be removed in NixOS 27.05. Consider using 'idris2' instead."
+    )
   ];
 
   # https://hydra.nixos.org/build/42769611/nixlog/1/raw
