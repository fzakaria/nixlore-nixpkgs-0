From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-unwrapped: drop unused fish/nodejs/python from nativeCheckInputs
Date: Wed, 24 Jun 2026 11:22:36 +0000
Message-ID: <534903.patch.890d4de78029@nixpkgs.nixlore.dev>
In-Reply-To: <534903@nixpkgs.nixlore.dev>
References: <534903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534903/commits/890d4de7802911622c8e991ce0b19c2b64f70b8e
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were needed for the full `make functionaltest` (provider and
terminal tests, src/clint.py) which has always been disabled because
it is flaky. Since 1d4bf652382f flipped doCheck to true with the
reduced `functionaltest__treesitter` target, they became active build
inputs without being used by any test that actually runs.

Pulling in fish here made its rebuild account grow so much that bumps
would need to go through staging now, which is very unpractical.

Verified that `nix build -f . neovim-unwrapped` still passes the
treesitter checkPhase.
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 22 --------------------
 1 file changed, 22 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index aeb2807ce0f7..109883fc5e67 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -22,12 +22,6 @@
   nix-update-script,
   writableTmpDirAsHomeHook,
   wasmSupport ? false,
-
-  # now defaults to false because some tests can be flaky (clipboard etc), see
-  # also: https://github.com/neovim/neovim/issues/16233
-  nodejs ? null,
-  fish ? null,
-  python3 ? null,
 }:
 
 let
@@ -194,22 +188,6 @@ stdenv.mkDerivation (
       pkg-config
     ];
 
-    # extra programs test via `make functionaltest`
-    nativeCheckInputs =
-      let
-        pyEnv = python3.withPackages (
-          ps: with ps; [
-            pynvim
-            msgpack
-          ]
-        );
-      in
-      [
-        fish
-        nodejs
-        pyEnv # for src/clint.py
-      ];
-
     postPatch =
       lib.optionalString wasmSupport ''
         substituteInPlace src/nvim/CMakeLists.txt \
