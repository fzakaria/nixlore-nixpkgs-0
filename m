From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdl: 2.6 -> 2.7
Date: Thu, 18 Jun 2026 21:12:40 +0000
Message-ID: <533104.patch.42a1888117e8@nixpkgs.nixlore.dev>
In-Reply-To: <533104@nixpkgs.nixlore.dev>
References: <533104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533104/commits/42a1888117e859b7dfb6baf72fe0b85b1971a8e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to the new Meson build system.

(cherry picked from commit 38098ee064a4eafa4e303d2423d539b02a930101)
---
 pkgs/by-name/qd/qdl/package.nix | 36 +++++++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix
index fcd080c60d05..bde84a5f85f2 100644
--- a/pkgs/by-name/qd/qdl/package.nix
+++ b/pkgs/by-name/qd/qdl/package.nix
@@ -2,32 +2,56 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
+  meson,
   pkg-config,
   libxml2,
   libusb1,
+  libzip,
+  cmocka,
+  ninja,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qdl";
-  version = "2.6";
+  version = "2.7";
 
   src = fetchFromGitHub {
     owner = "linux-msm";
     repo = "qdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/lvKMC0bJdfqhPCuBYChX/6Aybpu+cPg0Vjl2HDbOeE=";
+    hash = "sha256-oZ/1Pe81VOAmZiywSC2jC1OcDtaH84GAuo8AqiE77d4=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  patches = [
+    # allow VERSION to be overridden, will land in 2.8
+    (fetchpatch2 {
+      url = "https://github.com/linux-msm/qdl/commit/6f8700ed81b3614baa12786a9845c9abeab1e178.patch";
+      hash = "sha256-fDC34Wq4MadDDLHVQ5zuRKE2zD2dOMTU8EGINcJTYuI=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    cmocka
+    ninja
+  ];
   buildInputs = [
     libxml2
     libusb1
+    libzip
   ];
 
-  makeFlags = [
-    "VERSION=${finalAttrs.src.rev}"
-    "prefix=${placeholder "out"}"
+  mesonFlags = [
+    "--prefix=${placeholder "out"}"
+    "-DVERSION=${finalAttrs.src.rev}"
+
+    # Tests currently fail to link but seem rather new
+    # https://github.com/linux-msm/qdl/issues/260
+    # test_contents_selectors.c:(.text+0x234e): undefined reference to `firehose_alloc_op'
+    "-Dtests=disabled"
   ];
 
   enableParallelBuilding = true;
