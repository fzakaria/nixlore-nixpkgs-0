From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] tinyxxd: 1.3.8 -> 1.3.10
Date: Mon, 09 Feb 2026 21:54:50 +0000
Message-ID: <488875.patch.ab082af08248@nixpkgs.nixlore.dev>
In-Reply-To: <488875@nixpkgs.nixlore.dev>
References: <488875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488875/commits/ab082af0824844f5389c54d0d231cbc67a0452d7
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/xyproto/tinyxxd/compare/v1.3.8...v1.3.10
---
 pkgs/by-name/ti/tinyxxd/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ti/tinyxxd/package.nix b/pkgs/by-name/ti/tinyxxd/package.nix
index df2f55197c10..2dc0d8342afa 100644
--- a/pkgs/by-name/ti/tinyxxd/package.nix
+++ b/pkgs/by-name/ti/tinyxxd/package.nix
@@ -2,30 +2,21 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   installShellFiles,
   vim,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinyxxd";
-  version = "1.3.8";
+  version = "1.3.10";
 
   src = fetchFromGitHub {
     repo = "tinyxxd";
     owner = "xyproto";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ePLqbcwlqBK/x645Yf5pgHSCtBSd3mqktAHhomxU3dM=";
+    hash = "sha256-DrAwUwaiEnaOCo0YLXSaAJDEyBJ4t7mVxEarDSO6XeU=";
   };
 
-  patches = [
-    # Darwin fails to build due to the warning from the unused `-fno-plt` being turned into an error.
-    (fetchpatch2 {
-      url = "https://github.com/xyproto/tinyxxd/commit/63ee0f4a03b06ded1eb531129240a4f0880a41dc.patch?full_index=1";
-      hash = "sha256-sZG7hZUmF0PK2TYcUfHXTz2VCwe5Ba6cm3CVJ9aA2SQ=";
-    })
-  ];
-
   nativeBuildInputs = [ installShellFiles ];
 
   installFlags = [ "PREFIX=$(out)" ];
