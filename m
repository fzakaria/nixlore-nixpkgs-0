From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NVIDIA version 570.181
Date: Fri, 05 Sep 2025 18:50:38 +0000
Message-ID: <440006.c3259415216@nixpkgs.nixlore.dev>
In-Reply-To: <440006@nixpkgs.nixlore.dev>
References: <440006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440006#issuecomment-3259415216
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update; now I **cannot** reproduce download errors :-\ :tada:

TLDR: I'm prepared to blame upstream (NVIDIA) for download issues, and maybe congratulate 'em too for resolving download issues.

> Note; last night I had to halt rebuild when it got to LLVM stuff, with a forceful power-off, because device went fully unresponsive.
>
> That combo-ed with how Nix wants to copy the whole repo into the store when leveraging Flake `inputs.nixos-unstable` _encourage_ me to try re-running re-build **without** OpenSSL version bump.

I am not yet smort enough with overlays, overrides, etc. combo-ed with Flakes to provide a quicker route to testing OpenSSL stuff.  Seems like something like the following _should_ work, but that popped all sorts of errors/warnings :shrug:

```diff
diff --git a/flake.nix b/flake.nix
index 5792a4d..e5b6180 100644
--- a/flake.nix
+++ b/flake.nix
@@ -34,11 +34,33 @@
   let
     hostname = "nixos";
     system = "x86_64-linux";
+    pkgs = import nixpkgs {
+      inherit system;
+      overlays = [
+        (final: prev: {
+          openssl_3_5 = prev.openssl_3_5.overrideAttrs rec {
+            version = "3.5.2";
+            hash = "sha256-xTpH5eRByTDDkoz3v2+wDl0Sm2MOCqhzsIJYZW5zRew=";
+            src = prev.fetchurl {
+              url =
+                if prev.lib.versionOlder version "3.0" then
+                  let
+                    versionFixed = builtins.replaceStrings [ "." ] [ "_" ] version;
+                  in
+                  "https://github.com/openssl/openssl/releases/download/OpenSSL_${versionFixed}/openssl-${version}.tar.gz"
+                else
+                  "https://github.com/openssl/openssl/releases/download/openssl-${version}/openssl-${version}.tar.gz";
+              inherit hash;
+            };
+          };
+        })
+      ];
+    };
   in
   {
     nixosConfigurations."${hostname}" = nixpkgs.lib.nixosSystem {
       inherit system;
-      specialArgs = attrs;
+      specialArgs = attrs // { inherit (pkgs) openssl_3_5; };
       modules = [
```

...  regardless, as the actual download issues, for now, are resolved I'll be closing this Issue.

Oh and big thanks to @magicquark for all the help, and sanity check(s)!

---

## Edit 2025-09-05 22:03 UTC

Update for any future folks that happen across this ;-)

I couldn't help but pick at figuring out `overlay` with Flake system level config and, though I'm probably (almost certainly) making mistakes, the following seems to not throw any errors;

```diff
diff --git a/flake.nix b/flake.nix
index 5792a4d..4cf4e11 100644
--- a/flake.nix
+++ b/flake.nix
@@ -34,12 +34,37 @@
   let
     hostname = "nixos";
     system = "x86_64-linux";
+
+    overlays = [
+      (final: prev:
+      let
+        pkgs = nixpkgs.legacyPackages.${system};
+      in
+      {
+        openssl_3_5 = prev.openssl_3_5.overrideAttrs rec {
+          version = "3.5.2";
+          hash = "sha256-xTpH5eRByTDDkoz3v2+wDl0Sm2MOCqhzsIJYZW5zRew=";
+          src = pkgs.fetchurl {
+            url =
+              if pkgs.lib.versionOlder version "3.0" then
+                let
+                  versionFixed = builtins.replaceStrings [ "." ] [ "_" ] version;
+                in
+                "https://github.com/openssl/openssl/releases/download/OpenSSL_${versionFixed}/openssl-${version}.tar.gz"
+              else
+                "https://github.com/openssl/openssl/releases/download/openssl-${version}/openssl-${version}.tar.gz";
+            inherit hash;
+          };
+        };
+      })
+    ];
   in
   {
     nixosConfigurations."${hostname}" = nixpkgs.lib.nixosSystem {
       inherit system;
       specialArgs = attrs;
       modules = [
+        { nixpkgs.overlays = overlays; }
         ./configuration.nix
         home-manager.nixosModules.home-manager
         {
```
