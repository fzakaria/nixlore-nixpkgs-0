From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fetchurl: restructure with lib.extendMkDerivation (not formatted)
Date: Sun, 26 Oct 2025 20:09:49 +0000
Message-ID: <455994.patch.bf3e7097f36b@nixpkgs.nixlore.dev>
In-Reply-To: <455994@nixpkgs.nixlore.dev>
References: <455994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455994/commits/bf3e7097f36b4c184622cfa2eda7b003333b35ab
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 30 ++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 8e26d02fe8b0..189b22413d93 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -53,6 +53,28 @@ let
 
 in
 
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+
+  excludeDrvArgNames = [
+    # Passed via passthru
+    "url"
+
+    # Name-related attributes
+    # TODO(@ShamrockLee): Pass them.
+    "name"
+    "pname"
+    "version"
+
+    # Hash attributes will be map to the corresponding outputHash*
+    "hash"
+    "sha1"
+    "sha256"
+    "sha512"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
 {
   # URL to fetch.
   url ? "",
@@ -212,7 +234,6 @@ let
       "${lib.head mirrorList}${lib.elemAt mirrorSplit 1}";
 in
 
-stdenvNoCC.mkDerivation (
   (
     if (pname != "" && version != "") then
       { inherit pname version; }
@@ -307,5 +328,8 @@ stdenvNoCC.mkDerivation (
       inherit url resolvedUrl;
     }
     // passthru;
-  }
-)
+  };
+
+  # No ellipsis
+  inheritFunctionArgs = false;
+}
