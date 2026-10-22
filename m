From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stack: update cabal file for semaphore-compat >= 2.0
Date: Thu, 22 Oct 2026 19:29:32 +0000
Message-ID: <577504.patch.bce3e63ce7f9@nixpkgs.nixlore.dev>
In-Reply-To: <577504@nixpkgs.nixlore.dev>
References: <577504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577504/commits/bce3e63ce7f9276d3be6d98c4fef841fe8bf7a3a
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cabal file update is part of semaphore-compat 2.0 support[1].  We
include the cabal file update using substituteInPlace instead of
fetchpatch because the hackage-revised cabal file is used in the
build.

[1]: https://github.com/commercialhaskell/stack/pull/6935
---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 54cce44d1f89..b8e19c834c77 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -200,6 +200,11 @@ with haskellLib;
           prePatch = ''
             ${drv.prePatch or ""}
             find doc src -type f -exec sed -i -e 's/\r$//' '{}' '+'
+
+            # part of semaphore-compat 2.0 support
+            substituteInPlace stack.cabal \
+              --replace-fail 'semaphore-compat >=1.0.0 && <2' 'semaphore-compat >=2.0.1' \
+              --replace-fail 'semaphore-compat >=1.0.0 && < 2' 'semaphore-compat >=2.0.1'
           '';
         }) super.stack
       );
