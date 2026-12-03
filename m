From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maxcso: 1.13.0 -> 1.13.0-unstable-2024-01-25
Date: Thu, 03 Dec 2026 18:50:05 +0000
Message-ID: <597167.patch.0454e1cdb28c@nixpkgs.nixlore.dev>
In-Reply-To: <597167@nixpkgs.nixlore.dev>
References: <597167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597167/commits/0454e1cdb28c8d0c639b2a6a034b31506d47ca30
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ma/maxcso/package.nix | 33 ++++++++++++++++++++++++------
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/maxcso/package.nix b/pkgs/by-name/ma/maxcso/package.nix
index a7e69e3dd301..4d3079ce41b0 100644
--- a/pkgs/by-name/ma/maxcso/package.nix
+++ b/pkgs/by-name/ma/maxcso/package.nix
@@ -2,29 +2,50 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  pkg-config,
+  libdeflate,
   libuv,
   lz4,
   zlib,
+  unstableGitUpdater,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "maxcso";
-  version = "1.13.0";
+  version = "1.13.0-unstable-2024-01-25";
 
   src = fetchFromGitHub {
     owner = "unknownbrackets";
     repo = "maxcso";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-6LjR1ZMZsi6toz9swPzNmSAlrUykwvVdYi1mR8Ctq5U=";
+    rev = "961f232cf99d546b2b7e704c0ecf3fc5bea52221";
+    hash = "sha256-j/3fGi7tU7T02V4uPK/hUmAervHBOGpfbhJXH7g5Ib0=";
   };
 
+  # Use libdeflate from nixpkgs
+  postPatch = ''
+    rm -r libdeflate
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
+    libdeflate
     libuv
     lz4
     zlib
   ];
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "USE_EXTERNAL_LIBDEFLATE=1"
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
 
   meta = {
     homepage = "https://github.com/unknownbrackets/maxcso";
@@ -34,4 +55,4 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.isc;
     mainProgram = "maxcso";
   };
-})
+}
