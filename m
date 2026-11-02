From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] attic-server: use system sqlite and zstd
Date: Mon, 02 Nov 2026 20:39:23 +0000
Message-ID: <582403.patch.ada56e923a53@nixpkgs.nixlore.dev>
In-Reply-To: <582403@nixpkgs.nixlore.dev>
References: <582403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582403/commits/ada56e923a538e60e961e4e4a538e5f0b9e968c2
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, incl. sqlite and zstd.
this fixes the build on current staging-next.

https://hydra.nixos.org/build/351600317
---
 pkgs/by-name/at/attic-client/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
index 38a5ca86c26e..d5bdff845577 100644
--- a/pkgs/by-name/at/attic-client/package.nix
+++ b/pkgs/by-name/at/attic-client/package.nix
@@ -5,6 +5,8 @@
   nixVersions,
   nixosTests,
   boost,
+  sqlite,
+  zstd,
   pkg-config,
   stdenv,
   installShellFiles,
@@ -35,7 +37,14 @@ rustPlatform.buildRustPackage {
     installShellFiles
   ];
 
-  buildInputs = lib.optional needNixInclude nix ++ [ boost ];
+  buildInputs = [
+    boost
+  ]
+  ++ lib.optionals needNixInclude [ nix ]
+  ++ lib.optionals (lib.elem "attic-server" crates) [
+    sqlite
+    zstd
+  ];
 
   cargoBuildFlags = lib.concatMapStrings (c: "-p ${c} ") crates;
   cargoHash = "sha256-UGgM78QEWJ2QgbQhxEI+yLYXH6T4ey+1oenPTMlJ3GU=";
