From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] umami: 3.5.0 -> 3.5.1
Date: Sun, 06 Dec 2026 01:23:15 +0000
Message-ID: <598159.patch.b9944013b9b4@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/b9944013b9b47efc862ef1b03a0696ff7ebd8d2f
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/umami-software/umami/releases/tag/v3.5.1

(cherry picked from commit 247d44146513017b55f6c17b5bb24c8db6c731ec)
---
 pkgs/by-name/um/umami/package.nix  | 26 ++++++++------------------
 pkgs/by-name/um/umami/sources.json |  6 +++---
 2 files changed, 11 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index d8c32e4fcdbe..719631f02ec5 100644
--- a/pkgs/by-name/um/umami/package.nix
+++ b/pkgs/by-name/um/umami/package.nix
@@ -49,12 +49,12 @@ let
   # to guarantee compatibility.
   prisma-engines' = prisma-engines_7.overrideAttrs (
     finalAttrs: prevAttrs: {
-      version = "7.10.0";
+      version = "7.10.1";
       src = fetchFromGitHub {
         owner = "prisma";
         repo = "prisma-engines";
         tag = finalAttrs.version;
-        hash = "sha256-GRpfrAZrpAgW06v5IaY44JguA1fGyJJ3fxC+pCfg18c=";
+        hash = "sha256-Hzsim5lb36lib6ym+2Twd2VQo3QKU3x5rq867RuvSXQ=";
       };
       cargoHash = "sha256-zLl2ErsCTXZVShPFLH94GLJ0q2FrMnfnecnfKD7VDL4=";
 
@@ -72,24 +72,24 @@ let
     }).overrideAttrs
       (
         finalAttrs: prevAttrs: {
-          version = "7.10.0";
+          version = "7.10.1";
           src = fetchFromGitHub {
             owner = "prisma";
             repo = "prisma";
             tag = finalAttrs.version;
-            hash = "sha256-VOKqrTD18XaCDQ2l5AgND4L8r4OJ3JXJvFgQJ+h1xUw=";
+            hash = "sha256-hqYjtgr6fAGg44PkEy5XsnMmTrvoQ/JQWySEdCNu5oA=";
           };
           pnpmDeps = prevAttrs.pnpmDeps.override {
             inherit (finalAttrs) src version;
             fetcherVersion = 4;
-            hash = "sha256-mhE2TwouRdtg8XTTFCfx8SwImo3vNd5GVcHg01+Xhl0=";
+            hash = "sha256-N7dbJ064+vFRjvCmpz5Fr5Xk3egVXxQo1LDILwgBeGo=";
           };
         }
       );
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "umami";
-  version = "3.5.0";
+  version = "3.5.1";
 
   nativeBuildInputs = [
     makeWrapper
@@ -103,19 +103,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "umami-software";
     repo = "umami";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W3y4o5Jre/3VjhxRD2UJHSaLrBlEji9slhL732MEiOE=";
+    hash = "sha256-ww9tlNgIc0GbKJk4NpEEFtc+30S31Bn71bJTuCLn4WA=";
   };
 
-  patches = [
-    # https://github.com/umami-software/umami/security/advisories/GHSA-vhf9-rcmp-v5fc
-    # CVE-2026-138445
-    (fetchpatch2 {
-      name = "CVE-2026-138445.patch";
-      url = "https://github.com/umami-software/umami/commit/98937e71bd776a44c58190051a58cdac811a5daf.patch?full_index=1";
-      hash = "sha256-+kz+GSmh1uZ2DmAR/cJwxq65EtR0jSdk9eeS8t8Z3uc=";
-    })
-  ];
-
   postPatch = ''
     # Umami uses next/font/google, which tries to download from Google Fonts at build time.
     # Replace that code with a copy of the required font(s) from nixpkgs instead.
@@ -142,7 +132,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-oVHfFS1LQSnUm2z2STz6IjPnIfwsAjrud85/9w0l08w=";
+    hash = "sha256-CwptjG5RCrqhy1dk2GUHKhBQAHW36hh93QA8ltvj2BI=";
   };
 
   env.NODE_ENV = "production";
diff --git a/pkgs/by-name/um/umami/sources.json b/pkgs/by-name/um/umami/sources.json
index 0690464df373..15844aeb0598 100644
--- a/pkgs/by-name/um/umami/sources.json
+++ b/pkgs/by-name/um/umami/sources.json
@@ -1,7 +1,7 @@
 {
   "geocities": {
-    "rev": "7bb50366d6668c3cd2d97ad0a519f70247d65dff",
-    "date": "2026-11-12",
-    "hash": "sha256-uVk286ePZKwGJUa0TNFbSPUqTXDknzLPk5Gmj0Jas6U="
+    "rev": "3cd6e1904df0fa817efab99f886108e958e41f05",
+    "date": "2026-12-01",
+    "hash": "sha256-vETApNNlOlQaXvL9qzzfbqtqMewrpTyXwL1HOEfRd10="
   }
 }
