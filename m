From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idris: add deprecation notice for 26.11
Date: Sun, 22 Nov 2026 16:56:14 +0000
Message-ID: <591781.patch.7e4da0abc64e@nixpkgs.nixlore.dev>
In-Reply-To: <591781@nixpkgs.nixlore.dev>
References: <591781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591781/commits/7e4da0abc64eb087c08b472d30cf021881362ccd
X-GitHub-Login: sternenseemann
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
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1b671a301d5a..c7549e8f4213 100644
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
