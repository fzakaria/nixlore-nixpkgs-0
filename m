From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kismet: fix build on non-x86_64 platforms
Date: Fri, 13 Nov 2026 05:44:07 +0000
Message-ID: <587516.patch.7cec940610ff@nixpkgs.nixlore.dev>
In-Reply-To: <587516@nixpkgs.nixlore.dev>
References: <587516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587516/commits/7cec940610ff98915285e6f6681758db319cf654
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described in https://github.com/kismetwireless/kismet/issues/717.
---
 pkgs/by-name/ki/kismet/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/ki/kismet/package.nix b/pkgs/by-name/ki/kismet/package.nix
index d2c6e895a263..e47dc6560757 100644
--- a/pkgs/by-name/ki/kismet/package.nix
+++ b/pkgs/by-name/ki/kismet/package.nix
@@ -5,6 +5,7 @@
   binutils,
   elfutils,
   fetchFromGitHub,
+  fetchpatch,
   glib,
   libbtbb,
   libcap,
@@ -43,6 +44,22 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-thYxqddJuRUDRLx5lhuDEHOQIqYNuj/OHo/KJETXqnc=";
   };
 
+  patches = [
+    # Fix build on arm64, PowerPC, and s390x.
+    # https://github.com/kismetwireless/kismet/issues/717
+    (fetchpatch {
+      name = "fix-arm64-build.patch";
+      url = "https://github.com/kismetwireless/kismet/commit/7410efd22776cf0921156739bd454024a603e028.patch";
+      hash = "sha256-N9rRk0wOh5LqYm5CkneXR9t8/HPpR8RW4mIMmo35Ui8=";
+    })
+    (fetchpatch {
+      name = "fix-s390x-build.patch";
+      url = "https://github.com/kismetwireless/kismet/commit/ee38d431029e0095efa32e89080b0e23bb75e0c0.patch";
+      includes = [ "protobuf_decode.h" ];
+      hash = "sha256-mDyfpt404j+N5d9r2L4qm7lWd8xPolCugJBLAlE3Hms=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace Makefile.in \
       --replace-fail "-m 4550" ""
@@ -114,6 +131,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!withSensors) [
     "--disable-lmsensors"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isS390x [
+    "--disable-usbwifi"
   ];
 
   enableParallelBuilding = true;
