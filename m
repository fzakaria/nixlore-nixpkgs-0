From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] fetchItchIo: run python with -P
Date: Tue, 17 Nov 2026 18:55:50 +0000
Message-ID: <589612.patch.a25c95e183e1@nixpkgs.nixlore.dev>
In-Reply-To: <589612@nixpkgs.nixlore.dev>
References: <589612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589612/commits/a25c95e183e1d80b38515a08c95d2f4c98084918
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
 pkgs/build-support/fetchitchio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchitchio/default.nix b/pkgs/build-support/fetchitchio/default.nix
index 0b27914eb8e4..1090cb7561c6 100644
--- a/pkgs/build-support/fetchitchio/default.nix
+++ b/pkgs/build-support/fetchitchio/default.nix
@@ -112,7 +112,7 @@ lib.extendMkDerivation {
         builder = builtins.toFile "builder.sh" ''
           source "$NIX_ATTRS_SH_FILE"
           runHook preFetch
-          python ${./fetchitchio.py}
+          python -P ${./fetchitchio.py}
           runHook postFetch
         '';
       }
