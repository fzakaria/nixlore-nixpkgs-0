From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] docuseal: switch to source based pdfium
Date: Mon, 27 Apr 2026 04:31:51 +0000
Message-ID: <513864.patch.c26cbc718f31@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864/commits/c26cbc718f31d51cf262467de711cc8515f787f2
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.4 xhigh
---
 pkgs/by-name/do/docuseal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docuseal/package.nix b/pkgs/by-name/do/docuseal/package.nix
index 07b4cb72f217..ddcde1354d3b 100644
--- a/pkgs/by-name/do/docuseal/package.nix
+++ b/pkgs/by-name/do/docuseal/package.nix
@@ -5,7 +5,7 @@
   bundlerEnv,
   nixosTests,
   ruby_4_0,
-  pdfium-binaries,
+  pdfium,
   leptonica,
   makeWrapper,
   fetchYarnDeps,
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram $out/bin/rails \
       --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
-          pdfium-binaries
+          pdfium
           leptonica
         ]
       }"
