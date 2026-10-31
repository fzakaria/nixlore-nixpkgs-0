From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open62541: 1.4.20 -> 1.4.22, modernize
Date: Sat, 31 Oct 2026 00:06:44 +0000
Message-ID: <581196.patch.17f5b94f9695@nixpkgs.nixlore.dev>
In-Reply-To: <581196@nixpkgs.nixlore.dev>
References: <581196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581196/commits/17f5b94f9695f5434c7462c1d91184d84de378bf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/open62541/open62541/releases/tag/v1.4.21
https://github.com/open62541/open62541/releases/tag/v1.4.22

(cherry picked from commit 382c51f2088bc8ce4562f9b664ed39febcb124ac)
---
 pkgs/by-name/op/open62541/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/open62541/package.nix b/pkgs/by-name/op/open62541/package.nix
index cb93a55a8484..5ab2f58faebc 100644
--- a/pkgs/by-name/op/open62541/package.nix
+++ b/pkgs/by-name/op/open62541/package.nix
@@ -33,16 +33,19 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "open62541";
-  version = "1.4.20";
+  version = "1.4.22";
 
   src = fetchFromGitHub {
     owner = "open62541";
     repo = "open62541";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-61NhpyI03gtNh0U/RbZvm9jYA79b20+2NLt1E9oU4fc=";
+    hash = "sha256-iOrLLCWpXbUfixxAPMm+J3Nu5Crgy4XAB27Izkhj+tI=";
     fetchSubmodules = true;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   cmakeFlags = [
     (lib.cmakeFeature "OPEN62541_VERSION" finalAttrs.src.rev)
     (lib.cmakeFeature "UA_NAMESPACE_ZERO" "FULL")
@@ -150,7 +153,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v(1[.]4[.][0-9]+)$"
+    ];
+  };
 
   passthru.tests =
     let
