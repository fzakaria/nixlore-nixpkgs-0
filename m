From: "Nivalux" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpdPackages.mod_tile: 0.8.1 -> 0.9.0
Date: Thu, 12 Nov 2026 12:31:07 +0000
Message-ID: <587170.patch.f9201d1e7f25@nixpkgs.nixlore.dev>
In-Reply-To: <587170@nixpkgs.nixlore.dev>
References: <587170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587170/commits/f9201d1e7f2521e52c1012f24fa0a129ec67247f
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi:qwen3.8-fn
---
 .../http/apache-modules/mod_tile/default.nix        | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/apache-modules/mod_tile/default.nix b/pkgs/servers/http/apache-modules/mod_tile/default.nix
index cdc8368c8456..477c774556fa 100644
--- a/pkgs/servers/http/apache-modules/mod_tile/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_tile/default.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchpatch2,
   lib,
   stdenv,
   cmake,
@@ -24,15 +25,23 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mod_tile";
-  version = "0.8.1";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "openstreetmap";
     repo = "mod_tile";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zDe+pFzK16K+8I0v1Z7p83PIgQlVDbjcnD4vzwdB1Oo=";
+    hash = "sha256-hIVkhcs6bvADpCZ5LA3MTEJX2EvkVSTwLnYRywZM/mg=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "cache-expire-tests-single-address-host.patch";
+      url = "https://github.com/openstreetmap/mod_tile/commit/a56b8f572c333a32dd8ce9f56298230fbd90ecee.patch?full_index=1";
+      hash = "sha256-e25bX2zw4oI9Ox96uPoKGh4ISbZzUvmQ+roC/nx8zb8=";
+    })
+  ];
+
   strictDeps = true;
   __structuredAttrs = true;
 
