From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yasr: fix build with gcc15
Date: Sat, 18 Apr 2026 17:08:53 +0000
Message-ID: <511186.patch.a5789507f570@nixpkgs.nixlore.dev>
In-Reply-To: <511186@nixpkgs.nixlore.dev>
References: <511186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511186/commits/a5789507f570e33977d0df2bfccd975db2133339
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yasr/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ya/yasr/package.nix b/pkgs/by-name/ya/yasr/package.nix
index 25c26298f2c7..70a23041c90e 100644
--- a/pkgs/by-name/ya/yasr/package.nix
+++ b/pkgs/by-name/ya/yasr/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchDebianPatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,6 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
     ./20_maxpathlen.patch
     ./30_conf.patch
     ./40_dectalk_extended_chars.patch
+    (fetchDebianPatch {
+      pname = "yasr";
+      version = "0.6.9";
+      debianRevision = "12";
+      patch = "gcc-15";
+      hash = "sha256-KraGxm1RegJpDGQMlo7OaLFBf8l+V8VO65ftjGDOJeg=";
+    })
   ]; # taken from the debian yasr package
 
   meta = {
