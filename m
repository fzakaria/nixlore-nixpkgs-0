From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] monosat: unbreak on darwin
Date: Wed, 02 Dec 2026 07:37:31 +0000
Message-ID: <596464.patch.b427430fd9bf@nixpkgs.nixlore.dev>
In-Reply-To: <596464@nixpkgs.nixlore.dev>
References: <596464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596464/commits/b427430fd9bfa18760f7ff15e7eb0b6fdef57fd0
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/mo/monosat/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/monosat/package.nix b/pkgs/by-name/mo/monosat/package.nix
index fb7fbbcebca5..79fee1528f1a 100644
--- a/pkgs/by-name/mo/monosat/package.nix
+++ b/pkgs/by-name/mo/monosat/package.nix
@@ -47,8 +47,6 @@ let
     license = if includeGplCode then lib.licenses.gpl2 else lib.licenses.mit;
     homepage = "https://github.com/sambayless/monosat";
     maintainers = [ lib.maintainers.acairncross ];
-    # last successful hydra build on darwin was in 2025
-    broken = stdenv.hostPlatform.isDarwin;
   };
 
   core = stdenv.mkDerivation {
@@ -101,9 +99,13 @@ let
         version
         src
         patches
-        meta
         ;
 
+      meta = meta // {
+        # pytest crashes with Trace/BPT trap in tests/test_graph.py on darwin
+        broken = stdenv.hostPlatform.isDarwin;
+      };
+
       build-system = [
         setuptools
         cython
