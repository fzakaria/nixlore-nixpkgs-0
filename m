From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upbound: 0.40.3 -> 0.56.0, upbound-main: 0.41.0-0.rc.0.152.g4da0ccab -> 0.57.0-9-g82577d52
Date: Thu, 03 Dec 2026 14:45:03 +0000
Message-ID: <597074.patch.b3ad5f8af8db@nixpkgs.nixlore.dev>
In-Reply-To: <597074@nixpkgs.nixlore.dev>
References: <597074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597074/commits/b3ad5f8af8db89e88c761d2e35e65b4d4660394f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a5c798ec7826069fb083fe5b385435571d6d53d)
---
 pkgs/by-name/up/upbound/package.nix         |  9 +------
 pkgs/by-name/up/upbound/sources-main.json   | 26 ++++++++++-----------
 pkgs/by-name/up/upbound/sources-stable.json | 26 ++++++++++-----------
 pkgs/by-name/up/upbound/update.hs           |  2 +-
 4 files changed, 28 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/up/upbound/package.nix b/pkgs/by-name/up/upbound/package.nix
index fac1636a88fc..3fa40dcda360 100644
--- a/pkgs/by-name/up/upbound/package.nix
+++ b/pkgs/by-name/up/upbound/package.nix
@@ -13,7 +13,6 @@ let
       lib.importJSON ./sources-main.json
     else
       lib.importJSON ./sources-stable.json;
-  arch = sources.archMap.${system};
 
 in
 stdenvNoCC.mkDerivation {
@@ -38,13 +37,7 @@ stdenvNoCC.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-
-    cp ./${arch}/up $out/bin/up
-    chmod +x $out/bin/up
-
-    cp ./${arch}/docker-credential-up $out/bin/docker-credential-up
-    chmod +x $out/bin/docker-credential-up
+    install -Dm755 -t $out/bin up docker-credential-up
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/up/upbound/sources-main.json b/pkgs/by-name/up/upbound/sources-main.json
index 675310331e1e..b64829713a03 100644
--- a/pkgs/by-name/up/upbound/sources-main.json
+++ b/pkgs/by-name/up/upbound/sources-main.json
@@ -7,30 +7,30 @@
   "fetchurlAttrSet": {
     "docker-credential-up": {
       "aarch64-darwin": {
-        "hash": "sha256-HVX0cbrUW9Fpjl5yhPOKqcW/2/pDGZnVGS0AdIb8Ub0=",
-        "url": "https://cli.upbound.io/main/v0.41.0-0.rc.0.152.g4da0ccab/bundle/docker-credential-up/darwin_arm64.tar.gz"
+        "hash": "sha256-5RSGurfqTB33V4b0XJRzGvOIhIO858MZScmelDWACjg=",
+        "url": "https://cli.upbound.io/main/v0.57.0-9-g82577d52/bundle/darwin_arm64/docker-credential-up.tar.gz"
       },
       "aarch64-linux": {
-        "hash": "sha256-deoM4C92EVDdLiTFdFBHYgUQ3UDzn1Lls5z/qL8Gwjs=",
-        "url": "https://cli.upbound.io/main/v0.41.0-0.rc.0.152.g4da0ccab/bundle/docker-credential-up/linux_arm64.tar.gz"
+        "hash": "sha256-KpaqFie2yYbBzM+3IykfhZtBLKTEnjjlcDnCsB2jVKc=",
+        "url": "https://cli.upbound.io/main/v0.57.0-9-g82577d52/bundle/linux_arm64/docker-credential-up.tar.gz"
       },
       "x86_64-linux": {
-        "hash": "sha256-3Cc34/LpcahZ8ADKVQOtAKvGNv5gC6mW9zFhHB9LqgA=",
-        "url": "https://cli.upbound.io/main/v0.41.0-0.rc.0.152.g4da0ccab/bundle/docker-credential-up/linux_amd64.tar.gz"
+        "hash": "sha256-wt5KKXZPTfcCOU5PfszSnq8X6Nsy4oBPIyLGLK3o3EE=",
+        "url": "https://cli.upbound.io/main/v0.57.0-9-g82577d52/bundle/linux_amd64/docker-credential-up.tar.gz"
       }
     },
     "up": {
       "aarch64-darwin": {
-        "hash": "sha256-PZJSpoENZWL3B6zeYA7oZuPdRz1WuMmPA3p2yf2q39g=",
-        "url": "https://cli.upbound.io/main/v0.41.0-0.rc.0.152.g4da0ccab/bundle/up/darwin_arm64.tar.gz"
+        "hash": "sha256-vsX8aLJJ7dzM1+J/OCvT0DaXzWmWpBrFYmpY8VdO/l0=",
+        "url": "https://cli.upbound.io/main/v0.57.0-9-g82577d52/bundle/darwin_arm64/up.tar.gz"
       },
       "aarch64-linux": {
-        "hash": "sha256-wbWLMrDG5oBk4vmkEY9S7ruAib7d1kY0J2s/YT8hSZA=",
-        "url": "https://cli.upbound.io/main/v0.41.0-0.rc.0.152.g4da0ccab/bundle/up/linux_arm64.tar.gz"
+        "hash": "sha256-btMoNB/alxU5W+gBmyWGdhW/yJxyf1Fv5L/WQ5dN7O4=",
+        "url": "https://cli.upbound.io/main/v0.57.0-9-g82577d52/bundle/linux_arm64/up.tar.gz"
       },
       "x86_64-linux": {
-        "hash": "sha256-4vLU6etUqoH/bNZrAVfJyedMpmxdXz0XLQRlj4Ct/eE=",
-        "url": "https://cli.upbound.io/main/v0.41.0-0.rc.0.152.g4da0ccab/bundle/up/linux_amd64.tar.gz"
+        "hash": "sha256-uDBNApTESvOQYsbtUTpGclIkFzFenKEoDMYZL6IGrw0=",
+        "url": "https://cli.upbound.io/main/v0.57.0-9-g82577d52/bundle/linux_amd64/up.tar.gz"
       }
     }
   },
@@ -39,5 +39,5 @@
     "aarch64-linux",
     "x86_64-linux"
   ],
-  "version": "0.41.0-0.rc.0.152.g4da0ccab"
+  "version": "0.57.0-9-g82577d52"
 }
diff --git a/pkgs/by-name/up/upbound/sources-stable.json b/pkgs/by-name/up/upbound/sources-stable.json
index fdf6028efebf..cbffaf6d9674 100644
--- a/pkgs/by-name/up/upbound/sources-stable.json
+++ b/pkgs/by-name/up/upbound/sources-stable.json
@@ -7,30 +7,30 @@
   "fetchurlAttrSet": {
     "docker-credential-up": {
       "aarch64-darwin": {
-        "hash": "sha256-RuYUtOeraMygkwwlwbqcSfhLfKclbhInkppOVFBxwuU=",
-        "url": "https://cli.upbound.io/stable/v0.40.3/bundle/docker-credential-up/darwin_arm64.tar.gz"
+        "hash": "sha256-QfGKgLj98YHsLhEqmAeJcFg2n36I4r4SXXRNNUy2Y88=",
+        "url": "https://cli.upbound.io/stable/v0.56.0/bundle/darwin_arm64/docker-credential-up.tar.gz"
       },
       "aarch64-linux": {
-        "hash": "sha256-qvZFOXKnj27h69/JPhqH5wu86nqAa/7pHZzzTxwSTcg=",
-        "url": "https://cli.upbound.io/stable/v0.40.3/bundle/docker-credential-up/linux_arm64.tar.gz"
+        "hash": "sha256-99VDEB/RzidGqQLZNquw7jUFsQMvtx+We90OWv9B24c=",
+        "url": "https://cli.upbound.io/stable/v0.56.0/bundle/linux_arm64/docker-credential-up.tar.gz"
       },
       "x86_64-linux": {
-        "hash": "sha256-eU9GsVmJtQZ5T6YrnrvV3cNZPCBD29JCqDIhyLt37Hk=",
-        "url": "https://cli.upbound.io/stable/v0.40.3/bundle/docker-credential-up/linux_amd64.tar.gz"
+        "hash": "sha256-zu2irgd31vm13Jk/3TxJqK/grWpdsJr1AwtTwK7PbZw=",
+        "url": "https://cli.upbound.io/stable/v0.56.0/bundle/linux_amd64/docker-credential-up.tar.gz"
       }
     },
     "up": {
       "aarch64-darwin": {
-        "hash": "sha256-9gwYejmN5mu2tYYHOiaC/R/38IdksZKP36BUXec/K9U=",
-        "url": "https://cli.upbound.io/stable/v0.40.3/bundle/up/darwin_arm64.tar.gz"
+        "hash": "sha256-OGvQvof4VNyYzDhx+36ljjmXLNXsVFb8FHZAqLKwwug=",
+        "url": "https://cli.upbound.io/stable/v0.56.0/bundle/darwin_arm64/up.tar.gz"
       },
       "aarch64-linux": {
-        "hash": "sha256-XiGtOrWEfF8CQvsrutyiP2XXGaAft0WC02sqiXTOBqs=",
-        "url": "https://cli.upbound.io/stable/v0.40.3/bundle/up/linux_arm64.tar.gz"
+        "hash": "sha256-JUVFOsMDcOa7m4x0NrMhh3KxlnuPNjIVnbUo1FahiD4=",
+        "url": "https://cli.upbound.io/stable/v0.56.0/bundle/linux_arm64/up.tar.gz"
       },
       "x86_64-linux": {
-        "hash": "sha256-17C2Igba/apKI4iTu8hIzlcI7PkXAAwM/eqoBeuWcpw=",
-        "url": "https://cli.upbound.io/stable/v0.40.3/bundle/up/linux_amd64.tar.gz"
+        "hash": "sha256-kzlivjryeT3RFFv+UQHddeJScRNqyRZUTRrzmZPRYK8=",
+        "url": "https://cli.upbound.io/stable/v0.56.0/bundle/linux_amd64/up.tar.gz"
       }
     }
   },
@@ -39,5 +39,5 @@
     "aarch64-linux",
     "x86_64-linux"
   ],
-  "version": "0.40.3"
+  "version": "0.56.0"
 }
diff --git a/pkgs/by-name/up/upbound/update.hs b/pkgs/by-name/up/upbound/update.hs
index 11d41a852de5..8063a43656d3 100755
--- a/pkgs/by-name/up/upbound/update.hs
+++ b/pkgs/by-name/up/upbound/update.hs
@@ -75,7 +75,7 @@ main = do
   -- Build fetchurlAttrSet
   fetchurlAttrSet <- fmap Map.fromList $ forM ["docker-credential-up", "up"] $ \cmd -> do
     attrs <- forM (Map.toList archMapping) $ \(key, arch) -> do
-      let url = baseUrl ++ "/v" ++ version ++ "/bundle/" ++ cmd ++ "/" ++ arch ++ ".tar.gz"
+      let url = baseUrl ++ "/v" ++ version ++ "/bundle/" ++ arch ++ "/" ++ cmd ++ ".tar.gz"
       _hash <- readProcess "nix-prefetch-url" [url] ""
       let hash = T.unpack $ T.strip $ T.pack _hash
       _sha256Hash <- readProcess "nix" ["hash", "convert", hash, "--hash-algo", "sha256"] ""
