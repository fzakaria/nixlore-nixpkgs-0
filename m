From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenvAdapters.withCFlags: don't recommend a stdenv overlay
Date: Fri, 13 Nov 2026 19:33:40 +0000
Message-ID: <587809.patch.d38ae1d69a1c@nixpkgs.nixlore.dev>
In-Reply-To: <587809@nixpkgs.nixlore.dev>
References: <587809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587809/commits/d38ae1d69a1c399c37e7196591face1ee983a6c0
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/adapters.nix | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 8ba82d608b24..a6cef3632917 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -408,15 +408,25 @@ rec {
     Modify a stdenv so that it builds binaries with the specified list of
     compilerFlags appended and passed to the compiler.
 
-    This example would recompile every derivation on the system with
-    -funroll-loops and -O3 passed to each gcc invocation.
+    This example builds a single package with -funroll-loops and -O3
+    passed to each compiler invocation.
 
     Example:
-      nixpkgs.overlays = [
-        (self: super: {
-          stdenv = super.withCFlags [ "-funroll-loops" "-O3" ] super.stdenv;
-        })
-      ];
+      hello.override {
+        stdenv = stdenvAdapters.withCFlags [ "-funroll-loops" "-O3" ] stdenv;
+      }
+
+    To rebuild every package with the flags, use `config.replaceStdenv`
+    rather than overriding `stdenv` in an overlay. Overlays also apply to
+    the stdenv bootstrap stages, so the flags would reach the bootstrap
+    compilers, which may not support them (for example, -flto).
+
+    Example (Nixpkgs config, e.g. `nixpkgs.config` on NixOS):
+      replaceStdenv =
+        { pkgs }: pkgs.stdenvAdapters.withCFlags [ "-funroll-loops" "-O3" ] pkgs.stdenv;
+
+    Cross package sets (pkgsCross, pkgsStatic, ...) ignore
+    `config.replaceStdenv`; use `config.replaceCrossStdenv` for those.
   */
   withCFlags =
     compilerFlags:
