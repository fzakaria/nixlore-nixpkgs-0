From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mle: use Lua 5.5
Date: Wed, 07 Oct 2026 15:17:49 +0000
Message-ID: <571360.patch.5fb014c65cde@nixpkgs.nixlore.dev>
In-Reply-To: <571360@nixpkgs.nixlore.dev>
References: <571360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571360/commits/5fb014c65cde28a99d0986f80a3826ca7b57b9d8
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select Lua 5.5 instead of Lua 5.4. mle 1.8.1 creates its state with
luaL_newstate and opens libraries with luaL_openlibs, so the Lua 5.5
C API changes do not affect it. The existing postPatch already rewrites
upstream's hardcoded lua5.4 header and library names to the generic
names provided by the selected interpreter.

Upstream master has since switched those names to Lua 5.5 without any
C changes.

https://github.com/adsr/mle/commit/3325a1b73d546201c419d9150ff3a10d13ebcb6d

Built on x86_64-linux with all 79 upstream tests passing, and the
binary links liblua.so.5.5. A user script run through `mle -x` reported
Lua 5.5 and saw the mle API table.

Related to NixOS/nixpkgs#570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ml/mle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ml/mle/package.nix b/pkgs/by-name/ml/mle/package.nix
index fb843782406d..4bc355aa62cb 100644
--- a/pkgs/by-name/ml/mle/package.nix
+++ b/pkgs/by-name/ml/mle/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pcre2,
   uthash,
-  lua5_4,
+  lua5_5,
   makeWrapper,
   installShellFiles,
 }:
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     pcre2
     uthash
-    lua5_4
+    lua5_5
   ];
 
   doCheck = true;
