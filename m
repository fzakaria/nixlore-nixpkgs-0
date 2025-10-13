From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bambu-studio: use Clang
Date: Mon, 13 Oct 2025 14:45:02 +0000
Message-ID: <451691.patch.50ddd6a1bcdf@nixpkgs.nixlore.dev>
In-Reply-To: <451691@nixpkgs.nixlore.dev>
References: <451691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451691/commits/50ddd6a1bcdf657bc91b95487210dcc6501e45aa
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same reason as Prusa.
---
 pkgs/by-name/ba/bambu-studio/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
index 441b62d5a67f..cb75744b290c 100644
--- a/pkgs/by-name/ba/bambu-studio/package.nix
+++ b/pkgs/by-name/ba/bambu-studio/package.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  clangStdenv,
   lib,
   binutils,
   fetchFromGitHub,
@@ -54,7 +55,10 @@ let
         ];
       });
 in
-stdenv.mkDerivation (finalAttrs: {
+# Build with clang even on Linux, because GCC uses absolutely obscene amounts of memory
+# on this particular code base (OOM with 32GB memory and --cores 16 on GCC, succeeds
+# with --cores 32 on clang).
+clangStdenv.mkDerivation (finalAttrs: {
   pname = "bambu-studio";
   version = "02.02.02.56";
 
