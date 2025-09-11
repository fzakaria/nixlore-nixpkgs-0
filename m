From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] svt-av1: 3.0.2 -> 3.1.2
Date: Thu, 11 Sep 2025 16:38:55 +0000
Message-ID: <442086.patch.9e4e11412db4@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/9e4e11412db42c64afd56b3dbc86af235c7a1024
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://gitlab.com/AOMediaCodec/SVT-AV1/-/releases/v3.1.0
- https://gitlab.com/AOMediaCodec/SVT-AV1/-/releases/v3.1.1
- https://gitlab.com/AOMediaCodec/SVT-AV1/-/releases/v3.1.2
---
 pkgs/by-name/sv/svt-av1/package.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1/package.nix b/pkgs/by-name/sv/svt-av1/package.nix
index 71d65c1d9311..5425ae389ec7 100644
--- a/pkgs/by-name/sv/svt-av1/package.nix
+++ b/pkgs/by-name/sv/svt-av1/package.nix
@@ -2,11 +2,9 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch2,
   gitUpdater,
   cmake,
   nasm,
-  cpuinfo,
 
   # for passthru.tests
   ffmpeg,
@@ -14,22 +12,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "svt-av1";
-  version = "3.0.2";
+  version = "3.1.2";
 
   src = fetchFromGitLab {
     owner = "AOMediaCodec";
     repo = "SVT-AV1";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-WS9awjnJV0ok6ePlLcpHPAr2gsZjbZcdFSDEmyx7vwk=";
+    hash = "sha256-/CpcxdyC4qf9wdzzySMYw17FbjYpasT+QVykXSlx28U=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://gitlab.com/AOMediaCodec/SVT-AV1/-/commit/ec699561b51f3204e2df6d4c2578eea1f7bd52be.patch?full_index=1";
-      hash = "sha256-QVdvqWWT5tlNKBX9pQJwWgaOq+wNkYiBJTSeytRxrwo=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
   ]
@@ -37,10 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     nasm
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isx86_64 [
-    cpuinfo
-  ];
-
   cmakeFlags = [
     "-DSVT_AV1_LTO=ON"
   ];
