From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stellar-core: 26.1.0 -> 27.0.0
Date: Sun, 14 Jun 2026 02:08:20 +0000
Message-ID: <531533.patch.cd7755193cb0@nixpkgs.nixlore.dev>
In-Reply-To: <531533@nixpkgs.nixlore.dev>
References: <531533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531533/commits/cd7755193cb06aa4701482741eb6196ec9cfece5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb960045a04485141c5bf386c7c213d1d558ae1f)
---
 pkgs/by-name/st/stellar-core/package.nix | 84 +++++++++++++-----------
 1 file changed, 45 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
index 6b9f5bc6f446..e35e8dadd02f 100644
--- a/pkgs/by-name/st/stellar-core/package.nix
+++ b/pkgs/by-name/st/stellar-core/package.nix
@@ -48,53 +48,59 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stellar-core";
-  version = "26.1.0";
+  version = "27.0.0";
 
   src = fetchFromGitHub {
     owner = "stellar";
     repo = "stellar-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0bdomxjx+Qwvxu6NWUTYbLvoKwCvM0e5I3qwhKLEecM=";
+    hash = "sha256-ikTkp/r24xTJ+RDMlu5q8PmFvGUeLz/sejeIjOSmd5M=";
     fetchSubmodules = true;
   };
 
-  cargoDeps = symlinkJoin {
-    name = "stellar-core-${finalAttrs.version}-cargo-vendor-dir";
-    paths = [
-      (rustPlatform.fetchCargoVendor {
-        inherit (finalAttrs) src;
-        hash = "sha256-sm8cn288vb4aYJXNOwkjDmPQ8Ug0mnur5YcXH5sS2Sg=";
-      })
-    ]
-    ++
-      map
-        (
-          protocol:
-          rustPlatform.fetchCargoVendor {
-            pname = "stellar-core-${protocol}";
-            inherit (finalAttrs) version src;
-            cargoRoot = "src/rust/soroban/${protocol}";
-            hash =
-              {
-                p21 = "sha256-cUhi2YennW+tukwf0woP69bqf1ZMsQ4JDeNqpk0jYjg=";
-                p22 = "sha256-5mNAblS3TYXu5a1ThmIdbKC9hUg/3F8vUPvFex3G58U=";
-                p23 = "sha256-l1nqc4qrqWV8aKOd9NFUaOLw1Mags2znjbQixU5H3+Y=";
-                p24 = "sha256-P+Q8SNcuFX6diBYqGpkOwHtplK4y4PZxB+gj6MnpYDs=";
-                p25 = "sha256-9NhnB3bDQI1FLmr0zTYTjEYl8V8KteWbMefWObLDB/A=";
-                p26 = "sha256-OxkiWTzNtmYxB64OtLUwghAkcT//SnMZVfUXynFg2Bg=";
-              }
-              .${protocol};
-          }
-        )
-        [
-          "p21"
-          "p22"
-          "p23"
-          "p24"
-          "p25"
-          "p26"
-        ];
-  };
+  cargoDeps =
+    let
+      sorobanProtocolHashes = {
+        p21 = "sha256-cUhi2YennW+tukwf0woP69bqf1ZMsQ4JDeNqpk0jYjg=";
+        p22 = "sha256-5mNAblS3TYXu5a1ThmIdbKC9hUg/3F8vUPvFex3G58U=";
+        p23 = "sha256-l1nqc4qrqWV8aKOd9NFUaOLw1Mags2znjbQixU5H3+Y=";
+        p24 = "sha256-P+Q8SNcuFX6diBYqGpkOwHtplK4y4PZxB+gj6MnpYDs=";
+        p25 = "sha256-9NhnB3bDQI1FLmr0zTYTjEYl8V8KteWbMefWObLDB/A=";
+        p26 = "sha256-OxkiWTzNtmYxB64OtLUwghAkcT//SnMZVfUXynFg2Bg=";
+        p27 = "sha256-KcsyPBJLUOwRAtp95IYFiZZNMi1xWmYW7XXG+bMucmY=";
+      };
+    in
+    symlinkJoin {
+      name = "stellar-core-${finalAttrs.version}-cargo-vendor-dir";
+      paths = [
+        (rustPlatform.fetchCargoVendor {
+          inherit (finalAttrs) src;
+          hash = "sha256-e7WGYm5RLmg9vjcMjy98RBW0QqjGTd8cPPeilhYbZ2I=";
+        })
+      ]
+      ++ lib.mapAttrsToList (
+        protocol: hash:
+        rustPlatform.fetchCargoVendor {
+          pname = "stellar-core-${protocol}";
+          inherit (finalAttrs) version src;
+          cargoRoot = "src/rust/soroban/${protocol}";
+          inherit hash;
+        }
+      ) sorobanProtocolHashes;
+      postBuild = ''
+        # `soroban-synth-wasm` resolves this path relative to the vendored git
+        # source root, but cargo vendors the workspace crates with versioned
+        # directory names.
+        for source in "$out"/source-git-*; do
+          for dir in "$source"/soroban-env-common-*; do
+            if [ -d "$dir" ] && [ ! -e "$source"/soroban-env-common ]; then
+              ln -s "$(basename "$dir")" "$source"/soroban-env-common
+            fi
+            break
+          done
+        done
+      '';
+    };
 
   strictDeps = true;
 
