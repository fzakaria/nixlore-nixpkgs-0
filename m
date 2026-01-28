From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-modules/generic-stack-builder.nix: move env variables into env for structuredAttrs
Date: Wed, 28 Jan 2026 13:59:29 +0000
Message-ID: <484738.patch.d2cd6dcfb9a1@nixpkgs.nixlore.dev>
In-Reply-To: <484738@nixpkgs.nixlore.dev>
References: <484738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484738/commits/d2cd6dcfb9a10a1d6c731dbf0da29f71199a2e5a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/generic-stack-builder.nix | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-stack-builder.nix b/pkgs/development/haskell-modules/generic-stack-builder.nix
index 47e0a4086674..384467091804 100644
--- a/pkgs/development/haskell-modules/generic-stack-builder.nix
+++ b/pkgs/development/haskell-modules/generic-stack-builder.nix
@@ -47,19 +47,21 @@ stdenv.mkDerivation (
       stackHook
     ];
 
-    STACK_PLATFORM_VARIANT = "nix";
-    STACK_IN_NIX_SHELL = 1;
-    STACK_IN_NIX_EXTRA_ARGS = extraArgs;
+    env = {
+      STACK_PLATFORM_VARIANT = "nix";
+      STACK_IN_NIX_SHELL = 1;
+      STACK_IN_NIX_EXTRA_ARGS = extraArgs;
 
-    # XXX: workaround for https://ghc.haskell.org/trac/ghc/ticket/11042.
-    LD_LIBRARY_PATH = lib.makeLibraryPath (LD_LIBRARY_PATH ++ buildInputs);
-    # ^^^ Internally uses `getOutput "lib"` (equiv. to getLib)
+      # XXX: workaround for https://ghc.haskell.org/trac/ghc/ticket/11042.
+      LD_LIBRARY_PATH = lib.makeLibraryPath (LD_LIBRARY_PATH ++ buildInputs);
+      # ^^^ Internally uses `getOutput "lib"` (equiv. to getLib)
 
-    # Non-NixOS git needs cert
-    GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+      # Non-NixOS git needs cert
+      GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
-    # Fixes https://github.com/commercialhaskell/stack/issues/2358 krank:ignore-line
-    LANG = "en_US.UTF-8";
+      # Fixes https://github.com/commercialhaskell/stack/issues/2358 krank:ignore-line
+      LANG = "en_US.UTF-8";
+    };
 
     preferLocalBuild = true;
 
