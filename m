From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx: backport update mime-types from freenginx
Date: Thu, 11 Dec 2025 12:48:05 +0000
Message-ID: <469891.patch.073c08b4da52@nixpkgs.nixlore.dev>
In-Reply-To: <469891@nixpkgs.nixlore.dev>
References: <469891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469891/commits/073c08b4da525ecd5a679a9a09a7f3e9949651a5
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/generic.nix     | 15 +++++++++++++
 pkgs/servers/http/nginx/mainline.nix    | 18 +++++++++++++++-
 pkgs/servers/http/nginx/stable.nix      | 18 +++++++++++++++-
 pkgs/servers/http/openresty/default.nix | 23 ++++++++++++++++++++
 pkgs/servers/http/tengine/default.nix   | 28 +++++++++++++++++++++++++
 5 files changed, 100 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index cffe00f39527..fd7617c0ed85 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -224,6 +224,21 @@ stdenv.mkDerivation {
         ./nix-etag-1.15.4.patch
         ./nix-skip-check-logs-path.patch
       ]
+      # Backport update mime-types from freenginx.
+      ++ [
+        (fetchpatch {
+          url = "https://github.com/freenginx/nginx/commit/b2f1ac35fe1d458f06008624fdc50ef99844a7bb.patch";
+          sha256 = "sha256-V2pqB6j43te8Q7wOU9GHHRs4Gm22duSiELrwxfD4fgY=";
+        })
+        (fetchpatch {
+          url = "https://github.com/freenginx/nginx/commit/4e12815b7590520417203543ccb7f116444711c9.patch";
+          sha256 = "sha256-ZV7beyblllvhEyuvxlscbEZqisBpO6XyFmJwYMpneYU=";
+        })
+        (fetchpatch {
+          url = "https://github.com/freenginx/nginx/commit/83ed572828ef4a82b2941c536411332242b71060.patch";
+          sha256 = "sha256-zlWUMU4OMyMPUKmWMv5Vg4Ey0G/aTjRbVdvU/Z2a+cE=";
+        })
+      ]
       # Upstream may be against cross-compilation patches.
       # https://trac.nginx.org/nginx/ticket/2240 https://trac.nginx.org/nginx/ticket/1928#comment:6
       # That dev quit the project in 2024 so the stance could be different now.
diff --git a/pkgs/servers/http/nginx/mainline.nix b/pkgs/servers/http/nginx/mainline.nix
index 5d33385c2bf1..ae9405a4cb9f 100644
--- a/pkgs/servers/http/nginx/mainline.nix
+++ b/pkgs/servers/http/nginx/mainline.nix
@@ -1,6 +1,22 @@
-{ callPackage, ... }@args:
+{ callPackage, fetchpatch, ... }@args:
 
 callPackage ./generic.nix args {
   version = "1.29.7";
   hash = "sha256-Zz+PuMCWHET72UENYWGDFFNgm0QGPT8pSCU/wrVpITk=";
+
+  # Backport update mime-types from freenginx.
+  extraPatches = [
+    (fetchpatch {
+      url = "https://github.com/freenginx/nginx/commit/77ee09313a4281d891f9fa0bf325de36e9a8c933.patch";
+      sha256 = "sha256-1SB+SwtHx1zU31S3EVUs73b57LIRxD5jr5FHqAgluqM=";
+    })
+    (fetchpatch {
+      url = "https://github.com/freenginx/nginx/commit/6e44afc355ae5262506bdbf9d692d5cc7cb20994.patch";
+      sha256 = "sha256-pKlXcXPGjmvtPH2P2ewkakjNrQ4w/x3Y2GHjgg4OdIg=";
+    })
+    (fetchpatch {
+      url = "https://github.com/freenginx/nginx/commit/c85785e4116e6b175946682fc6d17d32312c20ee.patch";
+      sha256 = "sha256-gKXMUHCBiahpfNTgBUoxm5haCweAIHZHHCGL72QkoGA=";
+    })
+  ];
 }
diff --git a/pkgs/servers/http/nginx/stable.nix b/pkgs/servers/http/nginx/stable.nix
index 7191c6d93fd3..4a9a77946683 100644
--- a/pkgs/servers/http/nginx/stable.nix
+++ b/pkgs/servers/http/nginx/stable.nix
@@ -1,6 +1,22 @@
-{ callPackage, ... }@args:
+{ callPackage, fetchpatch, ... }@args:
 
 callPackage ./generic.nix args {
   version = "1.28.3";
   hash = "sha256-LJapRr+wiCohdE7UKXcKISOuGCjHxIZlCSmT3e6RqRg=";
+
+  # Backport update mime-types from freenginx.
+  extraPatches = [
+    (fetchpatch {
+      url = "https://github.com/freenginx/nginx/commit/77ee09313a4281d891f9fa0bf325de36e9a8c933.patch";
+      sha256 = "sha256-1SB+SwtHx1zU31S3EVUs73b57LIRxD5jr5FHqAgluqM=";
+    })
+    (fetchpatch {
+      url = "https://github.com/freenginx/nginx/commit/6e44afc355ae5262506bdbf9d692d5cc7cb20994.patch";
+      sha256 = "sha256-pKlXcXPGjmvtPH2P2ewkakjNrQ4w/x3Y2GHjgg4OdIg=";
+    })
+    (fetchpatch {
+      url = "https://github.com/freenginx/nginx/commit/c85785e4116e6b175946682fc6d17d32312c20ee.patch";
+      sha256 = "sha256-gKXMUHCBiahpfNTgBUoxm5haCweAIHZHHCGL72QkoGA=";
+    })
+  ];
 }
diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
index f527e6a6adb3..6abf4ac7e050 100644
--- a/pkgs/servers/http/openresty/default.nix
+++ b/pkgs/servers/http/openresty/default.nix
@@ -3,6 +3,7 @@
   runCommand,
   lib,
   fetchurl,
+  fetchpatch,
   perl,
   libpq,
   nixosTests,
@@ -41,6 +42,28 @@ callPackage ../nginx/generic.nix args rec {
 
   buildInputs = [ libpq ];
 
+  # Backport update mime-types from freenginx.
+  extraPatches = [
+    (fetchpatch {
+      url = "https://github.com/freenginx/nginx/commit/77ee09313a4281d891f9fa0bf325de36e9a8c933.patch";
+      sha256 = "sha256-tSfHRKYqf1HTvzOE483UzkqqWv7aX/z9Xn5AR21+zFo=";
+      extraPrefix = "bundle/nginx-${nginxVersion}/";
+      stripLen = 1;
+    })
+    (fetchpatch {
+      url = "https://github.com/freenginx/nginx/commit/6e44afc355ae5262506bdbf9d692d5cc7cb20994.patch";
+      sha256 = "sha256-rzfEG6AqMHHtWFTtasQ6sG3equPx9yeR/B5sR42hp54=";
+      extraPrefix = "bundle/nginx-${nginxVersion}/";
+      stripLen = 1;
+    })
+    (fetchpatch {
+      url = "https://github.com/freenginx/nginx/commit/c85785e4116e6b175946682fc6d17d32312c20ee.patch";
+      sha256 = "sha256-xtHe5MQiVsNCgs5O/byFEbFaQo0/F6W3muy9+Ak3Qr4=";
+      extraPrefix = "bundle/nginx-${nginxVersion}/";
+      stripLen = 1;
+    })
+  ];
+
   postPatch = ''
     substituteInPlace bundle/nginx-${nginxVersion}/src/http/ngx_http_core_module.c \
       --replace-fail '@nixStoreDir@' "$NIX_STORE" \
diff --git a/pkgs/servers/http/tengine/default.nix b/pkgs/servers/http/tengine/default.nix
index 6c7f37612f9e..e2cc11c1128f 100644
--- a/pkgs/servers/http/tengine/default.nix
+++ b/pkgs/servers/http/tengine/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   openssl,
   zlib,
   pcre,
@@ -53,6 +54,33 @@ stdenv.mkDerivation rec {
     ../nginx/nix-etag-1.15.4.patch
     ./check-resolv-conf.patch
     ../nginx/nix-skip-check-logs-path.patch
+  ]
+  # Backport update mime-types from freenginx.
+  ++ [
+    (fetchpatch {
+      url = "https://github.com/freenginx/nginx/commit/77ee09313a4281d891f9fa0bf325de36e9a8c933.patch";
+      sha256 = "sha256-1SB+SwtHx1zU31S3EVUs73b57LIRxD5jr5FHqAgluqM=";
+    })
+    (fetchpatch {
+      url = "https://github.com/freenginx/nginx/commit/6e44afc355ae5262506bdbf9d692d5cc7cb20994.patch";
+      sha256 = "sha256-pKlXcXPGjmvtPH2P2ewkakjNrQ4w/x3Y2GHjgg4OdIg=";
+    })
+    (fetchpatch {
+      url = "https://github.com/freenginx/nginx/commit/c85785e4116e6b175946682fc6d17d32312c20ee.patch";
+      sha256 = "sha256-gKXMUHCBiahpfNTgBUoxm5haCweAIHZHHCGL72QkoGA=";
+    })
+    (fetchpatch {
+      url = "https://github.com/freenginx/nginx/commit/b2f1ac35fe1d458f06008624fdc50ef99844a7bb.patch";
+      sha256 = "sha256-V2pqB6j43te8Q7wOU9GHHRs4Gm22duSiELrwxfD4fgY=";
+    })
+    (fetchpatch {
+      url = "https://github.com/freenginx/nginx/commit/4e12815b7590520417203543ccb7f116444711c9.patch";
+      sha256 = "sha256-ZV7beyblllvhEyuvxlscbEZqisBpO6XyFmJwYMpneYU=";
+    })
+    (fetchpatch {
+      url = "https://github.com/freenginx/nginx/commit/83ed572828ef4a82b2941c536411332242b71060.patch";
+      sha256 = "sha256-zlWUMU4OMyMPUKmWMv5Vg4Ey0G/aTjRbVdvU/Z2a+cE=";
+    })
   ];
 
   postPatch = ''
