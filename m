From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z3: 4.15.4 -> 4.15.7
Date: Wed, 11 Feb 2026 04:37:07 +0000
Message-ID: <489314.patch.0c6cf2ed8fe6@nixpkgs.nixlore.dev>
In-Reply-To: <489314@nixpkgs.nixlore.dev>
References: <489314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489314/commits/0c6cf2ed8fe60220b76195b20bbbc986fa361931
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the memory corruption, so remove patches.
---
 pkgs/by-name/z3/z3/package.nix | 32 +++++---------------------------
 1 file changed, 5 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index c68a8dfeb7b1..cf0f94c02bf2 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -29,40 +29,18 @@ assert
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "z3";
-  version = "4.15.4";
+  version = "4.15.7";
 
   src = fetchFromGitHub {
     owner = "Z3Prover";
     repo = "z3";
     rev = "z3-${finalAttrs.version}";
-    hash = "sha256-eyF3ELv81xEgh9Km0Ehwos87e4VJ82cfsp53RCAtuTo=";
+    hash = "sha256-bK02PkJ+gmexfqY8hLMhbFlX1AIhs8Cd08NaTGP7D3A=";
   };
 
-  patches =
-    lib.optionals useCmakeBuild [
-      ./fix-pkg-config-paths.patch
-    ]
-    ++ lib.optionals (lib.versionAtLeast finalAttrs.version "4.15.4") [
-      # fix Segmentation fault. See https://github.com/Z3Prover/z3/pull/8264 and
-      # https://github.com/NixOS/nixpkgs/issues/486491
-      (fetchpatch2 {
-        name = "preserve-the-initial-state-of-the-solver.patch";
-        url = "https://github.com/Z3Prover/z3/commit/850a3236adab92f9f6f569ac66ffbb69be179f4c.patch?full_index=1";
-        hash = "sha256-C6p+dj3i3DpOnd2wr+R8ZwClHoMFfk5i5/+JRhTDNcs=";
-      })
-      # needs to include a cosmetic change to apply patch for memory corruption
-      (fetchpatch2 {
-        name = "cosmetic-changes-to-i.patch";
-        url = "https://github.com/Z3Prover/z3/commit/243694379475d983605f87578452a330f3e3b28f.patch?full_index=1";
-        includes = [ "src/api/api_polynomial.cpp" ];
-        hash = "sha256-huo5S73WrFrEEUcaP+1LDQwGwo+n2iYT4x/OjK5rmqQ=";
-      })
-      (fetchpatch2 {
-        name = "fix-memory-corruption.patch";
-        url = "https://github.com/Z3Prover/z3/commit/e7b6f3f33bcc6c88a0f2ace47ff2f09b59239433.patch?full_index=1";
-        hash = "sha256-kEEeod4s8i9SI2e2TFD2U4yd1qEPoGnJOfE0y+1Cq6M=";
-      })
-    ];
+  patches = lib.optionals useCmakeBuild [
+    ./fix-pkg-config-paths.patch
+  ];
 
   strictDeps = true;
 
