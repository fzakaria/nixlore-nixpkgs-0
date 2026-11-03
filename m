From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: use PIE by default when using CGo and dynamic loading
Date: Tue, 03 Nov 2026 20:45:20 +0000
Message-ID: <582821.patch.dc3f362c2b70@nixpkgs.nixlore.dev>
In-Reply-To: <582821@nixpkgs.nixlore.dev>
References: <582821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582821/commits/dc3f362c2b708b3f31e6438e0930b2f7340ad3ac
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike previous attempts, this only affects buildGoModule, not Go itself.
Therefore, users who use flags like -race in CLI development workflows will
not be affected by this change.

Because CGO_ENABLED defaults to 1, most Go packages in Nixpkgs will
become PIE thanks to this change.
---
 pkgs/build-support/go/module.nix | 51 +++++++++++++++++++++-----------
 1 file changed, 33 insertions(+), 18 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 3c029a3c739c..f194942b8900 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -216,25 +216,40 @@ lib.extendMkDerivation {
 
       nativeBuildInputs = [ go ] ++ nativeBuildInputs;
 
-      env = args.env or { } // {
-        inherit (stdenv.hostPlatform.go) GOOS GOARCH;
-
-        GOTOOLCHAIN = "local";
-
-        CGO_ENABLED = args.env.CGO_ENABLED or go.CGO_ENABLED;
-
-        GOFLAGS = toString (
-          GOFLAGS
-          ++
-            lib.warnIf (lib.any (lib.hasPrefix "-mod=") GOFLAGS)
-              "use `proxyVendor` to control Go module/vendor behavior instead of setting `-mod=` in GOFLAGS"
-              (lib.optional (!finalAttrs.proxyVendor) "-mod=vendor")
-          ++
-            lib.warnIf (builtins.elem "-trimpath" GOFLAGS)
-              "`-trimpath` is added by default to GOFLAGS by buildGoModule when allowGoReference isn't set to true"
-              (lib.optional (!finalAttrs.allowGoReference) "-trimpath")
+      env =
+        args.env or { }
+        // (
+          let
+            CGO_ENABLED = args.env.CGO_ENABLED or go.CGO_ENABLED;
+          in
+          {
+            inherit (stdenv.hostPlatform.go) GOOS GOARCH;
+
+            GOTOOLCHAIN = "local";
+
+            inherit CGO_ENABLED;
+
+            GOFLAGS = toString (
+              GOFLAGS
+              ++
+                lib.warnIf (lib.any (lib.hasPrefix "-mod=") GOFLAGS)
+                  "use `proxyVendor` to control Go module/vendor behavior instead of setting `-mod=` in GOFLAGS"
+                  (lib.optional (!finalAttrs.proxyVendor) "-mod=vendor")
+              ++
+                lib.warnIf (builtins.elem "-trimpath" GOFLAGS)
+                  "`-trimpath` is added by default to GOFLAGS by buildGoModule when allowGoReference isn't set to true"
+                  (lib.optional (!finalAttrs.allowGoReference) "-trimpath")
+              ++
+                # Default to PIE binaries when CGo is enabled, and the output isn't static. Universally supporting PIE requires
+                # external linking, which requires CGo and by default causes dynamic loading. Under these conditions that's okay.
+                lib.optional (
+                  !(lib.any (lib.hasPrefix "-buildmode=") GOFLAGS)
+                  && CGO_ENABLED == 1
+                  && !stdenv.hostPlatform.isStatic
+                ) "-buildmode=pie"
+            );
+          }
         );
-      };
 
       inherit enableParallelBuilding;
 
