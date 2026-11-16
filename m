From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] libratbag: fix build with SWIG 4.5
Date: Mon, 16 Nov 2026 08:25:10 +0000
Message-ID: <588926.patch.2aa39413dda4@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/2aa39413dda4273ec3cbdd51f8ea051ff28d13fd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libratbag/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/li/libratbag/package.nix b/pkgs/by-name/li/libratbag/package.nix
index c919e6f1c7e1..cc87fa65e3cb 100644
--- a/pkgs/by-name/li/libratbag/package.nix
+++ b/pkgs/by-name/li/libratbag/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -31,6 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-dAWKDF5hegvKhUZ4JW2J/P9uSs4xNrZLNinhAff6NSc=";
   };
 
+  # Fix build with SWIG 4.5
+  # FIXME: remove after update
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/libratbag/libratbag/commit/1f4efda9553a5efbbd5be49def22f993ef1410ca.diff";
+      hash = "sha256-MXfEJdjUWNp7VfAqe+5rDS7rbZwfhXm/fBV46h7ZJkY=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
