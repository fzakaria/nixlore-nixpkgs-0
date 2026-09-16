From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_064/100]_ocamlPackages.letsencrypt:_1.1.0_=E2=86=92_2.1.?= =?utf-8?q?0?=
Date: Wed, 16 Sep 2026 23:01:09 +0000
Message-ID: <564045.patch.b360a4ea4c67@nixpkgs.nixlore.dev>
In-Reply-To: <564045@nixpkgs.nixlore.dev>
References: <564045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564045/commits/b360a4ea4c673546628c1c9befedf392a46f15ff
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/letsencrypt/app.nix         |  1 -
 .../ocaml-modules/letsencrypt/default.nix     | 26 +++++--------------
 .../ocaml-modules/letsencrypt/dns.nix         |  1 -
 3 files changed, 6 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/ocaml-modules/letsencrypt/app.nix b/pkgs/development/ocaml-modules/letsencrypt/app.nix
index f24cafffed76..7daf077774f5 100644
--- a/pkgs/development/ocaml-modules/letsencrypt/app.nix
+++ b/pkgs/development/ocaml-modules/letsencrypt/app.nix
@@ -16,7 +16,6 @@
 
 buildDunePackage {
   pname = "letsencrypt-app";
-  minimalOCamlVersion = "4.08";
 
   inherit (letsencrypt)
     src
diff --git a/pkgs/development/ocaml-modules/letsencrypt/default.nix b/pkgs/development/ocaml-modules/letsencrypt/default.nix
index 0966928123fd..b847fe86269c 100644
--- a/pkgs/development/ocaml-modules/letsencrypt/default.nix
+++ b/pkgs/development/ocaml-modules/letsencrypt/default.nix
@@ -2,17 +2,11 @@
   buildDunePackage,
   lib,
   fetchurl,
-  uri,
-  base64,
-  digestif,
+  jws,
+  lun,
   logs,
   fmt,
-  lwt,
-  mirage-crypto,
-  mirage-crypto-ec,
-  mirage-crypto-pk,
   x509,
-  yojson,
   ounit2,
   ptime,
   domain-name,
@@ -20,15 +14,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "letsencrypt";
-  version = "1.1.0";
+  version = "2.1.0";
 
   src = fetchurl {
     url = "https://github.com/mmaker/ocaml-letsencrypt/releases/download/v${finalAttrs.version}/letsencrypt-${finalAttrs.version}.tbz";
-    hash = "sha256-Iw55GffyG5tWA49hao1z9BX6p4N2+EKuhLIoOwG8EKM=";
+    hash = "sha256-fBSPKtt8roTqhzBlpf9rDg5Y1ieC2lS6XQJNQGncUO0=";
   };
 
-  minimalOCamlVersion = "4.08";
-
   buildInputs = [
     fmt
     ptime
@@ -36,16 +28,10 @@ buildDunePackage (finalAttrs: {
   ];
 
   propagatedBuildInputs = [
+    jws
     logs
-    yojson
-    lwt
-    base64
-    digestif
-    mirage-crypto
-    mirage-crypto-ec
-    mirage-crypto-pk
+    lun
     x509
-    uri
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/letsencrypt/dns.nix b/pkgs/development/ocaml-modules/letsencrypt/dns.nix
index 55772136d7d5..7f9938c8a2b1 100644
--- a/pkgs/development/ocaml-modules/letsencrypt/dns.nix
+++ b/pkgs/development/ocaml-modules/letsencrypt/dns.nix
@@ -11,7 +11,6 @@
 
 buildDunePackage {
   pname = "letsencrypt-dns";
-  minimalOCamlVersion = "4.08";
 
   inherit (letsencrypt)
     version
