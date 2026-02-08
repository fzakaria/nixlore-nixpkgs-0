From: "onethirtyfive" <onethirtyfive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: fails on git deps containing Cargo.toml files requiring nightly
Date: Sun, 08 Feb 2026 06:15:46 +0000
Message-ID: <488218.c3866280925@nixpkgs.nixlore.dev>
In-Reply-To: <488218@nixpkgs.nixlore.dev>
References: <488218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488218#issuecomment-3866280925
X-GitHub-Login: onethirtyfive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, ok, thanks for the info. Any interest in also having a repeatable `--exclude-glob` argument on the py util script? It makes opting out of undesirable toml files explicit.

I'm omitting the python guts, which are working locally. Something like this, additive and backward-compatible:

```diff
diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 15b6214a4ae3..026ea3eea1c3 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -38,6 +38,7 @@ in
   name ? if args ? pname && args ? version then "${args.pname}-${args.version}" else "cargo-deps",
   hash ? (throw "fetchCargoVendor requires a `hash` value to be set for ${name}"),
   nativeBuildInputs ? [ ],
+  excludeGlobs ? [ ],
   ...
 }@args:

@@ -50,6 +51,7 @@ let
     "version"
     "nativeBuildInputs"
     "hash"
+    "excludeGlobs"
   ];

   vendorStaging = stdenvNoCC.mkDerivation (
@@ -103,5 +105,6 @@ runCommand "${name}-vendor"
     ];
   }
   ''
-    fetch-cargo-vendor-util create-vendor "$vendorStaging" "$out"
+    fetch-cargo-vendor-util create-vendor "$vendorStaging" "$out" \
+      ${lib.optionalString (excludeGlobs != [ ]) (lib.concatMapStringsSep " " (glob: "--exclude-glob ${lib.escapeShellArg glob}") excludeGlobs)}
   ''
```

This would obviously be more useful for one-off `buildRustPackage` calls, but it makes the opt-out explicit and parameterized at the nix expression. Overkill?
