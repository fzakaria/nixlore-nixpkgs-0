From: "Quinn Heyman" <quinn@emo.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lolcode: 0.11.2 -> 1.3
Date: Tue, 01 Dec 2026 18:45:17 +0000
Message-ID: <596217.patch.805527f00c97@nixpkgs.nixlore.dev>
In-Reply-To: <596217@nixpkgs.nixlore.dev>
References: <596217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596217/commits/805527f00c97db6de34eebe607015f2b646e12ef
X-GitHub-Login: quinnputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lolcode/package.nix | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/lo/lolcode/package.nix b/pkgs/by-name/lo/lolcode/package.nix
index 5d7b718405f2..f514b3397809 100644
--- a/pkgs/by-name/lo/lolcode/package.nix
+++ b/pkgs/by-name/lo/lolcode/package.nix
@@ -2,38 +2,28 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   pkg-config,
   doxygen,
   cmake,
   readline,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
-
   pname = "lolcode";
-  version = "0.11.2";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "justinmeza";
     repo = "lci";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-VMBW3/sw+1kI6iuOckSPU1TIeY6QORcSfFLFkRYw3Gs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0ULDfDkTz+kpWhiRR31wTYmx6I0Ac8/Jrfg5fXWtUhA=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "cmake4-fix";
-      url = "https://github.com/justinmeza/lci/commit/42ac17a22ddce737664b39a50442e6623a7e51a2.patch?full_index=1";
-      hash = "sha256-UwsR13lAkSz4gFHS28MyS9Nd7oyfQR+0BCp2lFs5UP4=";
-    })
-  ];
-
   nativeBuildInputs = [
     pkg-config
     cmake
     doxygen
   ];
+
   buildInputs = [ readline ];
 
   # Maybe it clashes with lci scientific logic software package...
@@ -51,5 +41,4 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "lolcode-lci";
     platforms = lib.platforms.unix;
   };
-
 })
