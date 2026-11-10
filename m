From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json_c: apply memoryleak patch
Date: Tue, 10 Nov 2026 12:50:34 +0000
Message-ID: <586077.patch.e6b97f4ce538@nixpkgs.nixlore.dev>
In-Reply-To: <586077@nixpkgs.nixlore.dev>
References: <586077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586077/commits/e6b97f4ce538a26548822e2cd9a9a77dfbf1b5e9
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

json_c 0.19 introduced a memory leak on NDEBUG builds, leaking
significant amounts of memory in e.g. sway.
Backport the fixing commit from
https://github.com/json-c/json-c/pull/936 since there is no new
release yet.

Assisted-by: claude code (Claude Opus 5.5)
---
 pkgs/by-name/js/json_c/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/js/json_c/package.nix b/pkgs/by-name/js/json_c/package.nix
index 725ee97e1937..31c89c4cfea5 100644
--- a/pkgs/by-name/js/json_c/package.nix
+++ b/pkgs/by-name/js/json_c/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
 }:
 
@@ -16,6 +17,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ZfwVOU6PJKHSj7XVZh5BUb3VJ+lHXZVMPdHh5fgrock=";
   };
 
+  patches = [
+    # json_object_put() frees containers inside assert(), so NDEBUG builds
+    # leak every non-empty object/array. Remove with the next release.
+    # https://github.com/json-c/json-c/pull/936
+    (fetchpatch {
+      url = "https://github.com/json-c/json-c/commit/f291fa81c6f21d925ea771a8cca597f5886309cc.patch";
+      hash = "sha256-ZffSw1pfEfOH2ylRpJShdx7sTQR2nmPM/JIj/26UrDM=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
