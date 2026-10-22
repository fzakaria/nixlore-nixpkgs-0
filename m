From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stack: patch to replace memory with ram
Date: Thu, 22 Oct 2026 19:29:33 +0000
Message-ID: <577504.patch.2c7c15768e53@nixpkgs.nixlore.dev>
In-Reply-To: <577504@nixpkgs.nixlore.dev>
References: <577504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577504/commits/2c7c15768e5332eead51565fec0ff32bcb252520
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/commercialhaskell/stack/pull/6939/
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b8e19c834c77..32830fb76635 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -205,6 +205,10 @@ with haskellLib;
             substituteInPlace stack.cabal \
               --replace-fail 'semaphore-compat >=1.0.0 && <2' 'semaphore-compat >=2.0.1' \
               --replace-fail 'semaphore-compat >=1.0.0 && < 2' 'semaphore-compat >=2.0.1'
+
+            # https://github.com/commercialhaskell/stack/pull/6939/changes
+            substituteInPlace stack.cabal \
+              --replace-fail 'memory >=0.18.0' 'ram >= 0.21 && < 0.23'
           '';
         }) super.stack
       );
