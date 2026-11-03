From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dynamips: 0.2.23 -> 0.2.25
Date: Tue, 03 Nov 2026 12:25:34 +0000
Message-ID: <582664.patch.ca3381db92fb@nixpkgs.nixlore.dev>
In-Reply-To: <582664@nixpkgs.nixlore.dev>
References: <582664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582664/commits/ca3381db92fba400ba3887e3c033d72def25af13
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GNS3/dynamips/releases/tag/v0.2.25
---
 pkgs/by-name/dy/dynamips/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/dy/dynamips/package.nix b/pkgs/by-name/dy/dynamips/package.nix
index 59d53f71ac96..b87e320ff400 100644
--- a/pkgs/by-name/dy/dynamips/package.nix
+++ b/pkgs/by-name/dy/dynamips/package.nix
@@ -3,34 +3,28 @@
   stdenv,
   cmake,
   fetchFromGitHub,
-  fetchpatch,
   libelf,
   libpcap,
   nix-update-script,
+  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dynamips";
-  version = "0.2.23";
+  version = "0.2.25";
 
   src = fetchFromGitHub {
     owner = "GNS3";
     repo = "dynamips";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+h+WsZ/QrDd+dNrR6CJb2uMG+vbUvK8GTxFJZOxknL0=";
+    hash = "sha256-ms7MtMeGbfPIzhfSgSj7KkTaFhr+fuLz1cOKFHrjchQ=";
   };
 
-  patches = [
-    # https://github.com/GNS3/dynamips/issues/305
-    (fetchpatch {
-      name = "cmake4-compat.patch";
-      url = "https://github.com/GNS3/dynamips/commit/fdbbb7d3887eaa5b024bbcbcc14215f420a7e989.patch";
-      hash = "sha256-CbiPGrIqn9KGnZEPUw7LiH8dkqzjfu4UxW1f7Fzbwro=";
-    })
+  nativeBuildInputs = [
+    cmake
+    pkg-config
   ];
 
-  nativeBuildInputs = [ cmake ];
-
   buildInputs = [
     libelf
     libpcap
