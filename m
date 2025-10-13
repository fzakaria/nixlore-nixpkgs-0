From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] orca-slicer: use Clang
Date: Mon, 13 Oct 2025 14:45:03 +0000
Message-ID: <451691.patch.07ad8a9c8eee@nixpkgs.nixlore.dev>
In-Reply-To: <451691@nixpkgs.nixlore.dev>
References: <451691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451691/commits/07ad8a9c8eee10f46a822874ff9c8610493467cb
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same reason as Prusa.
---
 pkgs/by-name/or/orca-slicer/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 3af7a88fe49a..268cdc1afac2 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  clangStdenv,
   lib,
   binutils,
   fetchFromGitHub,
@@ -56,7 +57,10 @@ let
         ];
       });
 in
-stdenv.mkDerivation (finalAttrs: {
+# Build with clang even on Linux, because GCC uses absolutely obscene amounts of memory
+# on this particular code base (OOM with 32GB memory and --cores 16 on GCC, succeeds
+# with --cores 32 on clang).
+clangStdenv.mkDerivation (finalAttrs: {
   pname = "orca-slicer";
   version = "v2.3.1";
 
