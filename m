From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314: support with-tail-call-interp
Date: Sat, 27 Sep 2025 18:28:25 +0000
Message-ID: <446725.patch.7e5a3188caae@nixpkgs.nixlore.dev>
In-Reply-To: <446725@nixpkgs.nixlore.dev>
References: <446725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446725/commits/7e5a3188caae0b628448971376ac29d02125fdee
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 0b2a3e1a59d8..2344ac8d1c9e 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -79,6 +79,12 @@
   # https://docs.python.org/3/using/configure.html#cmdoption-enable-optimizations
   enableOptimizations ? false,
 
+  # Enable CPython's tail-call interpreter when supported
+  # https://docs.python.org/3.14/using/configure.html#cmdoption-with-tail-call-interp
+  enableTailCallInterp ? (
+    stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.version "19" && enableOptimizations
+  ),
+
   # improves performance, but remains reproducible
   enableNoSemanticInterposition ? true,
 
@@ -480,6 +486,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals enableOptimizations [
     "--enable-optimizations"
   ]
+  ++ optionals (pythonAtLeast "3.14" && enableTailCallInterp) [
+    "--with-tail-call-interp"
+  ]
   ++ optionals enableDebug [
     "--with-pydebug"
   ]
