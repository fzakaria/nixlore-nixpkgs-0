From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gcc: expose disableBootstrap as overridable argument
Date: Thu, 14 May 2026 00:41:07 +0000
Message-ID: <519966.patch.4cff168db9b0@nixpkgs.nixlore.dev>
In-Reply-To: <519966@nixpkgs.nixlore.dev>
References: <519966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519966/commits/4cff168db9b0d8faae8f17c46c3c7c8dc6b84721
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Promotes the existing let-binding to a function argument with the same
default expression, allowing call sites (e.g. stdenv's final-stage GCC)
to opt into GCC's 3-stage internal bootstrap without forking the
expression.
---
 pkgs/development/compilers/gcc/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 615cd2b3b19a..0c22071cc3c7 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -14,6 +14,7 @@
   langGo ? false,
   reproducibleBuild ? true,
   profiledCompiler ? false,
+  disableBootstrap ? !stdenv.hostPlatform.isDarwin && !profiledCompiler,
   langJit ? false,
   langRust ? false,
   cargo,
@@ -96,8 +97,6 @@ let
   #   "14.2.0" -> "14.2.0"
   baseVersion = lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version));
 
-  disableBootstrap = !stdenv.hostPlatform.isDarwin && !profiledCompiler;
-
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
   targetConfig = if (!hostIsTarget) then targetPlatform.config else null;
 
