From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexagonrpc: add tools output with sscregistrygen
Date: Sat, 01 Aug 2026 10:47:22 +0000
Message-ID: <548041.patch.8dad48e06a7d@nixpkgs.nixlore.dev>
In-Reply-To: <548041@nixpkgs.nixlore.dev>
References: <548041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548041/commits/8dad48e06a7df8861b7ccb6ba05fbddff4270174
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sscregistrygen` is used to create (sensor) registry files.

Put into a separate tools output to not pollute the closures of devices not needing this.
---
 pkgs/by-name/he/hexagonrpc/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/he/hexagonrpc/package.nix b/pkgs/by-name/he/hexagonrpc/package.nix
index fd21a813f146..dc0346b868ef 100644
--- a/pkgs/by-name/he/hexagonrpc/package.nix
+++ b/pkgs/by-name/he/hexagonrpc/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   meson,
   ninja,
+  pkg-config,
+  json_c,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,11 +19,27 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-OC6wXBCIW4XznWG0zzxRK3BzWMVK2Jq/gTL36sJV1PE=";
   };
 
+  outputs = [
+    "out"
+    "tools"
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
+    pkg-config
   ];
 
+  buildInputs = [
+    json_c
+  ];
+
+  # sscregistrygen is only compiled when json-c is available and meson doesn't install it
+  postInstall = ''
+    mkdir -p $tools/bin
+    install -Dm755 tools/sscregistrygen $tools/bin/sscregistrygen
+  '';
+
   meta = {
     description = "Daemon to communicate with Qualcomm DSPs";
     homepage = "https://github.com/linux-msm/hexagonrpc";
