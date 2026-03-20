From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libplacebo: 7.351.0 -> 7.360.1
Date: Fri, 20 Mar 2026 07:19:39 +0000
Message-ID: <501547.patch.e82d91782b7c@nixpkgs.nixlore.dev>
In-Reply-To: <501547@nixpkgs.nixlore.dev>
References: <501547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501547/commits/e82d91782b7c98967b426917c53818a682749a01
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://code.videolan.org/videolan/libplacebo/-/compare/v7.360..v7.351?from_project_id=380
---
 pkgs/by-name/li/libplacebo/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libplacebo/package.nix b/pkgs/by-name/li/libplacebo/package.nix
index 27eb81b1a73b..cd1a433c9e51 100644
--- a/pkgs/by-name/li/libplacebo/package.nix
+++ b/pkgs/by-name/li/libplacebo/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -22,24 +21,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libplacebo";
-  version = "7.351.0";
+  version = "7.360.1";
 
   src = fetchFromGitLab {
     domain = "code.videolan.org";
     owner = "videolan";
     repo = "libplacebo";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ccoEFpp6tOFdrfMyE0JNKKMAdN4Q95tP7j7vzUj+lSQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h8uMWRe4SysbKNLWdGYxAwj2k7yh4sO62/Ca30mRT3g=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "python-compat.patch";
-      url = "https://code.videolan.org/videolan/libplacebo/-/commit/12509c0f1ee8c22ae163017f0a5e7b8a9d983a17.patch";
-      hash = "sha256-RrlFu0xgLB05IVrzL2EViTPuATYXraM1KZMxnZCvgrk=";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     ninja
