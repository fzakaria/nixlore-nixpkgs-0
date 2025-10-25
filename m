From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: add option to build with chainloading support
Date: Sat, 25 Oct 2025 19:40:16 +0000
Message-ID: <455587.r3380215596@nixpkgs.nixlore.dev>
In-Reply-To: <455587@nixpkgs.nixlore.dev>
References: <455587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455587#pullrequestreview-3380215596
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails
```
nix-repl> :b m1n1    
error: builder for '/nix/store/5mzsfpv52smvxx8davglhwh16p460q1a-m1n1-1.5.2.drv' failed with exit code 1;
       last 6 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/kqi9mwfbn2dvwvwnpydpsz4ph9wnqphn-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > unpacking source archive
       > do not know how to unpack source archive
       For full logs, run 'nix log /nix/store/5mzsfpv52smvxx8davglhwh16p460q1a-m1n1-1.5.2.drv'.

nix-repl> :log m1n1
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/kqi9mwfbn2dvwvwnpydpsz4ph9wnqphn-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive 
do not know how to unpack source archive 
```
We'll need to fetch the submodules to add the rust crates into the source, then point to it with `cargoVendorDir`

```diff
diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index 45cc17a7f18c..052c7e694266 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -39,9 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "AsahiLinux";
     repo = "m1n1";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/TQpR/3OUM4OIrfv6cBgZigyLR0VKw6Rd1v9465wy3o=";
+    hash = "sha256-rxop5r+EVXnp1OVkGT6MUwcl6yNTJxJSJuruZiaou7g=";
+    fetchSubmodules = true;
   };
 
+  cargoVendorDir = ".";
+
   postPatch = lib.optionalString (customLogo != null) ''
     magick ${customLogo} -resize 128x128 data/custom_128.png
     magick ${customLogo} -resize 256x256 data/custom_256.png

```
