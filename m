From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-meet: 1.36.3 -> 1.38.0
Date: Wed, 25 Nov 2026 06:23:22 +0000
Message-ID: <592853.patch.55c9d8f23a56@nixpkgs.nixlore.dev>
In-Reply-To: <592853@nixpkgs.nixlore.dev>
References: <592853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592853/commits/55c9d8f23a5659557b7a9f44992279425f8851d5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lasuite-meet/frontend.nix | 2 +-
 pkgs/by-name/la/lasuite-meet/mail.nix     | 2 +-
 pkgs/by-name/la/lasuite-meet/package.nix  | 6 +++---
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-meet/frontend.nix b/pkgs/by-name/la/lasuite-meet/frontend.nix
index 92d57fe3a920..57c178255a2c 100644
--- a/pkgs/by-name/la/lasuite-meet/frontend.nix
+++ b/pkgs/by-name/la/lasuite-meet/frontend.nix
@@ -17,7 +17,7 @@ buildNpmPackage (finalAttrs: {
       src
       sourceRoot
       ;
-    hash = "sha256-xxIH3Ppknj6mEUEvAHAxaihon0sUx5Z1AxpqrOJMs3A=";
+    hash = "sha256-u7IWbvjVUlatLJQxFISOZQ5J7S9POgB0xjBnv59VyWg=";
   };
   npmBuildScript = "build";
 
diff --git a/pkgs/by-name/la/lasuite-meet/mail.nix b/pkgs/by-name/la/lasuite-meet/mail.nix
index 4cd1a92be272..13ac091af36e 100644
--- a/pkgs/by-name/la/lasuite-meet/mail.nix
+++ b/pkgs/by-name/la/lasuite-meet/mail.nix
@@ -22,7 +22,7 @@ buildNpmPackage (finalAttrs: {
     pname = "${finalAttrs.pname}-npm-deps";
     inherit version src;
     inherit (finalAttrs) sourceRoot;
-    hash = "sha256-RWh8DW9wcgjGVVfYb7dvyDcV/PNiUBgcOqxQG6bdtQQ=";
+    hash = "sha256-9nA5+QX27X2LCHO4VWiZ9r1I44IEw9ZP5yE4/NZOEyQ=";
   };
   npmBuildScript = "build";
 
diff --git a/pkgs/by-name/la/lasuite-meet/package.nix b/pkgs/by-name/la/lasuite-meet/package.nix
index 1b37c2cfb8f9..c96570a82117 100644
--- a/pkgs/by-name/la/lasuite-meet/package.nix
+++ b/pkgs/by-name/la/lasuite-meet/package.nix
@@ -6,13 +6,13 @@
   python3,
 }:
 let
-  version = "1.36.3";
+  version = "1.38.0";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "meet";
     tag = "v${version}";
-    hash = "sha256-lBo+fNusOI0mIBGQmjZ+s2JmEOIIie+khtMGBuoTxPM=";
+    hash = "sha256-jap7cbNRW8zK6WpyNfk2Rf+U8sLhK1ObYCya9qayA/0=";
   };
 
   meta = {
@@ -51,7 +51,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.12.6,<0.13.0" "uv_build"
+      --replace-fail "uv_build>=0.13.5,<0.14.0" "uv_build"
   '';
 
   build-system = with python.pkgs; [ uv-build ];
