From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave{,-origin}: convert all sha256 to hash in fetchurl
Date: Wed, 21 Oct 2026 05:15:54 +0000
Message-ID: <576693.patch.02e6d6a160d3@nixpkgs.nixlore.dev>
In-Reply-To: <576693@nixpkgs.nixlore.dev>
References: <576693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576693/commits/02e6d6a160d33d1eec8ba12fa6dfdeff3a4fa9b9
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/brave/make-brave.nix           |  2 +-
 .../browsers/brave/packages/brave-origin.nix           |  6 +++---
 .../networking/browsers/brave/packages/brave.nix       |  6 +++---
 pkgs/applications/networking/browsers/brave/update.py  | 10 ++++++++--
 4 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
index 50cfb1f515a8..a607d579a3c5 100644
--- a/pkgs/applications/networking/browsers/brave/make-brave.nix
+++ b/pkgs/applications/networking/browsers/brave/make-brave.nix
@@ -194,7 +194,7 @@ stdenv.mkDerivation {
   __structuredAttrs = true;
   strictDeps = true;
 
-  src = fetchurl { inherit (archive) url sha256; };
+  src = fetchurl { inherit (archive) url hash; };
 
   sourceRoot = lib.optionalString stdenv.hostPlatform.isDarwin "${darwinApp}.app";
 
diff --git a/pkgs/applications/networking/browsers/brave/packages/brave-origin.nix b/pkgs/applications/networking/browsers/brave/packages/brave-origin.nix
index 835a9a447552..6e1d5084c99c 100644
--- a/pkgs/applications/networking/browsers/brave/packages/brave-origin.nix
+++ b/pkgs/applications/networking/browsers/brave/packages/brave-origin.nix
@@ -7,15 +7,15 @@ rec {
   archives = {
     aarch64-linux = {
       url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin_${version}_arm64.deb";
-      sha256 = "89844415a6eeaa68e033ae1d4c7472036dcc537966c3a46a58a9b8a3212e554c";
+      hash = "sha256-iYREFabuqmjgM64dTHRyA23MU3lmw6RqWKm4oyEuVUw=";
     };
     x86_64-linux = {
       url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin_${version}_amd64.deb";
-      sha256 = "a20f953d7a12330bf6b7feaff05744cb83fcfd1fdbf7b621e39dec368775b287";
+      hash = "sha256-og+VPXoSMwv2t/6v8FdEy4P8/R/b97Yh453sNod1soc=";
     };
     aarch64-darwin = {
       url = "https://github.com/brave/brave-browser/releases/download/v${version}/Brave-Origin-arm64.dmg";
-      sha256 = "592bb5b360d21c76f749209a3fbc7287fd820fb7954e46c7679cfa2eb0497b2e";
+      hash = "sha256-WSu1s2DSHHb3SSCaP7xyh/2CD7eVTkbHZ5z6LrBJey4=";
     };
   };
 }
diff --git a/pkgs/applications/networking/browsers/brave/packages/brave.nix b/pkgs/applications/networking/browsers/brave/packages/brave.nix
index e8fc9c63682d..349d4491180c 100644
--- a/pkgs/applications/networking/browsers/brave/packages/brave.nix
+++ b/pkgs/applications/networking/browsers/brave/packages/brave.nix
@@ -6,15 +6,15 @@ rec {
   archives = {
     aarch64-linux = {
       url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_arm64.deb";
-      sha256 = "5efdd2356671eade31d3d0a59b2338931147f65f0db44863b6c23adea74ba1d2";
+      hash = "sha256-Xv3SNWZx6t4x09ClmyM4kxFH9l8NtEhjtsI63qdLodI=";
     };
     x86_64-linux = {
       url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
-      sha256 = "666f817b640a3284fbb5c9b34917b78854e2acd92fa7febad704dc2b29349be5";
+      hash = "sha256-Zm+Be2QKMoT7tcmzSRe3iFTirNkvp/661wTcKyk0m+U=";
     };
     aarch64-darwin = {
       url = "https://github.com/brave/brave-browser/releases/download/v${version}/Brave-Browser-arm64.dmg";
-      sha256 = "4129207d00e568c5dba080bb91cb3b92d5762600391a32b6debb8162518d6b06";
+      hash = "sha256-QSkgfQDlaMXboIC7kcs7ktV2JgA5GjK23ruBYlGNawY=";
     };
   };
 }
diff --git a/pkgs/applications/networking/browsers/brave/update.py b/pkgs/applications/networking/browsers/brave/update.py
index c9ec04777cdf..1c678b580420 100755
--- a/pkgs/applications/networking/browsers/brave/update.py
+++ b/pkgs/applications/networking/browsers/brave/update.py
@@ -1,6 +1,7 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i python3 -p python3
 
+import base64
 import os
 import urllib.request
 
@@ -24,6 +25,11 @@ def wget(url):
     return res.read().decode("ascii")
 
 
+def sha256_to_sri(hash):
+    hash = base64.b64encode(bytes.fromhex(hash)).decode('utf-8')
+    return f"sha256-{hash}"
+
+
 def get_version(base_url):
     # Grab version strings for each system, and make sure they all match.
     versions = set(
@@ -54,11 +60,11 @@ def write_package(flavor, version):
         for arch in download_urls[flavor].keys():
             url = download_urls[flavor][arch]
             hashurl = url.replace("${version}", version) + ".sha256"
-            hash = wget(hashurl).split(" ")[0]
+            hash = sha256_to_sri(wget(hashurl).split(" ")[0])
 
             print(f"    {arch} = {{", file=f)
             print(f'      url = "{url}";', file=f)
-            print(f'      sha256 = "{hash}";', file=f)
+            print(f'      hash = "{hash}";', file=f)
             print(f"    }};", file=f)
 
         print("  };", file=f)
