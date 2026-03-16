From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix eval cycle when doCheck is enabled for cross
Date: Mon, 16 Mar 2026 12:31:48 +0000
Message-ID: <485817.rc2940082102@nixpkgs.nixlore.dev>
In-Reply-To: <485817.rc2755533114@nixpkgs.nixlore.dev>
References: <485817@nixpkgs.nixlore.dev> <485817.rc2755533114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485817#discussion_r2940082102
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-windows.nix b/pkgs/development/haskell-modules/configuration-windows.nix
> @@ -6,6 +6,16 @@ in
>  
>  with haskellLib;
>  
> +let
> +  # Avoid a cycle by disabling tests and the external interpreter for packages that are dependencies of iserv-proxy.
> +  # These in particular can't rely on template haskell for cross-compilation anyway as they can't rely on iserv-proxy.
> +  # Also disable tests during iserv-proxy bootstrap since test packages tend to rely on TH for discovering test cases
> +  breakCrossCycle = lib.flip lib.pipe [

> I don't think it will work as is for the windows build, though - the _added_ dependencies in that case will not be taken from the same closure, so won't have these changes applied. Did you test that already?

Please disregard that part, I tested it myself now, and it seems to work.

I used the snippet from https://github.com/NixOS/nixpkgs/pull/485817/changes#r2805803965 in the following patch:

```diff
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 747738bf19b4..cc2eda689b73 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -2230,20 +2230,16 @@ builtins.intersectAttrs super {
 
   botan-bindings = super.botan-bindings.override { botan = pkgs.botan3; };
 
-  # Avoids a cycle by disabling use of the external interpreter for the packages that are dependencies of iserv-proxy.
-  # These in particular can't rely on template haskell for cross-compilation anyway as they can't rely on iserv-proxy.
-  inherit
-    (
-      let
-        noExternalInterpreter = overrideCabal {
-          enableExternalInterpreter = false;
-        };
-      in
-      lib.mapAttrs (_: noExternalInterpreter) { inherit (super) iserv-proxy network; }
-    )
-    iserv-proxy
-    network
-    ;
+  iserv-proxy =
+    let
+      override = overrideCabal {
+        doCheck = false;
+        enableExternalInterpreter = false;
+      };
+      overlay =
+        lib.mapAttrs (_: pkg: if (pkg ? isHaskellLibrary) then override pkg else pkg);
+    in
+      super.iserv-proxy.overrideScope (_: overlay);
 
   # Workaround for flaky test: https://github.com/basvandijk/threads/issues/10
   threads = appendPatch ./patches/threads-flaky-test.patch super.threads;
diff --git a/pkgs/development/haskell-modules/configuration-windows.nix b/pkgs/development/haskell-modules/configuration-windows.nix
index 5489c415f09c..735a55ca4068 100644
--- a/pkgs/development/haskell-modules/configuration-windows.nix
+++ b/pkgs/development/haskell-modules/configuration-windows.nix
@@ -37,21 +37,4 @@ with haskellLib;
   # Root cause seems to be undefined references to libffi as shown by linking errors if we instead use "-Wl,--disable-auto-import"
   # See https://github.com/rust-lang/rust/issues/132226#issuecomment-2445100058
   iserv-proxy = appendConfigureFlag "--ghc-option=-optl=-Wl,--disable-runtime-pseudo-reloc" super.iserv-proxy;
-
-  # Avoids a cycle by disabling use of the external interpreter for the packages that are dependencies of iserv-proxy.
-  # See configuration-nix.nix, where iserv-proxy and network are handled.
-  # On Windows, network depends on temporary (see above), which depends on random, which depends on splitmix.
-  inherit
-    (
-      let
-        noExternalInterpreter = overrideCabal {
-          enableExternalInterpreter = false;
-        };
-      in
-      lib.mapAttrs (_: noExternalInterpreter) { inherit (super) random splitmix temporary; }
-    )
-    random
-    splitmix
-    temporary
-    ;
 })
```

This still worked fine for both static and windows builds for me. (only eval'd windows, did not finish building)
