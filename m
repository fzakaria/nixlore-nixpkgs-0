From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worker: 5.2.2 -> 5.4.0
Date: Tue, 12 May 2026 04:15:23 +0000
Message-ID: <519242.patch.9be27d2dbc97@nixpkgs.nixlore.dev>
In-Reply-To: <519242@nixpkgs.nixlore.dev>
References: <519242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519242/commits/9be27d2dbc9747ab64105d7717b8cc93a72c8248
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/worker/package.nix | 40 +++++++++++++++++++++++++++---
 1 file changed, 37 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/worker/package.nix b/pkgs/by-name/wo/worker/package.nix
index 5122742e2e93..549e1d1f05d2 100644
--- a/pkgs/by-name/wo/worker/package.nix
+++ b/pkgs/by-name/wo/worker/package.nix
@@ -2,25 +2,59 @@
   lib,
   stdenv,
   fetchurl,
+  pkg-config,
+  avfs,
+  dbus,
+  file, # for libmagic
+  imlib2,
+  libice,
+  libsm,
   libx11,
+  libxft,
+  libxinerama,
+  lua,
+  openssl,
+  udisks2,
+  luaSupport ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "worker";
-  version = "5.2.2";
+  version = "5.4.0";
 
   src = fetchurl {
     url = "http://www.boomerangsworld.de/cms/worker/downloads/worker-${finalAttrs.version}.tar.gz";
-    hash = "sha256-xJxdOb6eEr8suf3u/vouYCGzTFugJpLtoKyCMeuoJv4=";
+    hash = "sha256-tH/EFfj2bx0LwiyN7FQIjH8xR270A1opV7Zror0Zk7I=";
   };
 
-  buildInputs = [ libx11 ];
+  nativeBuildInputs = [
+    avfs
+    pkg-config
+  ];
+
+  buildInputs = [
+    avfs
+    dbus
+    file
+    imlib2
+    libice
+    libsm
+    libx11
+    libxft
+    libxinerama
+    openssl
+    udisks2
+  ]
+  ++ lib.optionals luaSupport [
+    lua
+  ];
 
   outputs = [
     "out"
     "man"
   ];
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   meta = {
