From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fennel-ls: use Lua 5.5
Date: Tue, 06 Oct 2026 01:58:07 +0000
Message-ID: <570705.patch.90d0e9b3cf46@nixpkgs.nixlore.dev>
In-Reply-To: <570705@nixpkgs.nixlore.dev>
References: <570705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570705/commits/90d0e9b3cf468e34f5c4d6ac68b550795ab66d45
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select Lua 5.5 directly in the derivation and keep the Fennel package set
aligned with the interpreter input. Preserve the existing vendored build:
its bundled Fennel 1.6.0 explicitly supports Lua 5.5, as does the packaged
Fennel 1.6.1.

https://github.com/bakpakin/Fennel/blob/1.6.0/README.md#L101
https://github.com/bakpakin/Fennel/blob/1.6.1/README.md#L101
https://git.sr.ht/~xerool/fennel-ls/blob/0.2.4/docs/packaging.md

Built on x86_64-linux. All 109 upstream tests passed with Lua 5.5.1.
The installed server handled initialization, document diagnostics, hover,
syntax errors, and shutdown through the language-server protocol.

Assisted-by: Codex (GPT-6.1-sol)
---
 pkgs/by-name/fe/fennel-ls/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/fennel-ls/package.nix b/pkgs/by-name/fe/fennel-ls/package.nix
index 04d93f4dc434..39b889c99d9f 100644
--- a/pkgs/by-name/fe/fennel-ls/package.nix
+++ b/pkgs/by-name/fe/fennel-ls/package.nix
@@ -2,10 +2,14 @@
   lib,
   stdenv,
   fetchFromSourcehut,
-  lua,
-  luaPackages,
+  lua5_5,
   pandoc,
 }:
+
+let
+  lua = lua5_5;
+  luaPackages = lua.pkgs;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fennel-ls";
   version = "0.2.4";
