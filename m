From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite2: use build Python for fonttools
Date: Sat, 03 Oct 2026 02:15:36 +0000
Message-ID: <569642.patch.c7007b901870@nixpkgs.nixlore.dev>
In-Reply-To: <569642@nixpkgs.nixlore.dev>
References: <569642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569642/commits/c7007b901870fb47f17361248d2f6d8a4053fdfe
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FontTools runs while building graphite2, so select Python from the build platform. This fixes cross and static builds and avoids pulling target Python into native build inputs.

Assisted-by: TraeCode (GPT-5)
---
 pkgs/development/libraries/silgraphite/graphite2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/silgraphite/graphite2.nix b/pkgs/development/libraries/silgraphite/graphite2.nix
index 40ae39918d8c..087f64e44624 100644
--- a/pkgs/development/libraries/silgraphite/graphite2.nix
+++ b/pkgs/development/libraries/silgraphite/graphite2.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
+  buildPackages,
   llvmPackages,
-  python3,
   fetchurl,
   pkg-config,
   freetype,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    (python3.withPackages (ps: [ ps.fonttools ]))
+    (buildPackages.python3.withPackages (ps: [ ps.fonttools ]))
     cmake
   ];
   buildInputs = [
