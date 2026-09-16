From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.x509:_1.1.1_=E2=86=92_1.2.0?=
Date: Wed, 16 Sep 2026 20:03:10 +0000
Message-ID: <564010.patch.c84a6127bf25@nixpkgs.nixlore.dev>
In-Reply-To: <564010@nixpkgs.nixlore.dev>
References: <564010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564010/commits/c84a6127bf255fd8fc9b4d33fa6b3e61aad1c37d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.dns: 10.2.5 → 10.2.6
ocamlPackages.letsencrypt: 2.1.0 → 2.1.1
ocamlPackages.tls: 2.1.2 → 2.1.3

ocamlPackages.httpcats: fix tests
---
 .../development/ocaml-modules/dns/default.nix |  4 ++--
 .../ocaml-modules/httpcats/default.nix        |  3 +++
 .../ocaml-modules/httpcats/x509-1_2.patch     | 21 +++++++++++++++++++
 .../ocaml-modules/letsencrypt/default.nix     |  4 ++--
 .../development/ocaml-modules/tls/default.nix |  4 ++--
 .../ocaml-modules/x509/default.nix            |  4 ++--
 6 files changed, 32 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/httpcats/x509-1_2.patch

diff --git a/pkgs/development/ocaml-modules/dns/default.nix b/pkgs/development/ocaml-modules/dns/default.nix
index 3df6ed7dc2ff..157ccc5a96d5 100644
--- a/pkgs/development/ocaml-modules/dns/default.nix
+++ b/pkgs/development/ocaml-modules/dns/default.nix
@@ -18,13 +18,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "dns";
-  version = "10.2.5";
+  version = "10.2.6";
 
   minimalOCamlVersion = "4.13";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-dns/releases/download/v${finalAttrs.version}/dns-${finalAttrs.version}.tbz";
-    hash = "sha256-I68JGm5MEzIrf5CUV35tct/NXiPE7AD6NSDttP+fX+8=";
+    hash = "sha256-TD3yY91FlvhWNhX+NkTi+tWXi2aiaMPvNSCD1/7g/8g=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/httpcats/default.nix b/pkgs/development/ocaml-modules/httpcats/default.nix
index 27146ca900ea..4e38dedb5859 100644
--- a/pkgs/development/ocaml-modules/httpcats/default.nix
+++ b/pkgs/development/ocaml-modules/httpcats/default.nix
@@ -25,6 +25,9 @@ buildDunePackage (finalAttrs: {
     hash = "sha256-n0InZn+7jaDbf3WaMACdh3DPMfkfewmkcXQAVfR81rg=";
   };
 
+  # Fix tests with x509 1.2
+  patches = [ ./x509-1_2.patch ];
+
   propagatedBuildInputs = [
     h2
     h1
diff --git a/pkgs/development/ocaml-modules/httpcats/x509-1_2.patch b/pkgs/development/ocaml-modules/httpcats/x509-1_2.patch
new file mode 100644
index 000000000000..fffb064dfc0f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/httpcats/x509-1_2.patch
@@ -0,0 +1,21 @@
+diff --git a/test/test.ml b/test/test.ml
+index 3e49f87..88bb615 100644
+--- a/test/test.ml
++++ b/test/test.ml
+@@ -41,13 +41,14 @@ let server ?(port = 9451) handler =
+ module Ca = struct
+   let prefix =
+     X509.Distinguished_name.
+-      [ Relative_distinguished_name.singleton (CN "HTTPcats") ]
++      [ Relative_distinguished_name.singleton (CN (Common_name.v "HTTPcats")) ]
+ 
+   let cacert_dn =
+     X509.Distinguished_name.(
+       prefix
+       @ [
+-          Relative_distinguished_name.singleton (CN "Ephemeral CA for httpcats")
++          Relative_distinguished_name.singleton
++            (CN (Common_name.v "Ephemeral CA for httpcats"))
+         ])
+ 
+   let cacert_lifetime = Ptime.Span.v (365, 0L)
diff --git a/pkgs/development/ocaml-modules/letsencrypt/default.nix b/pkgs/development/ocaml-modules/letsencrypt/default.nix
index b847fe86269c..c7ec2d8aa671 100644
--- a/pkgs/development/ocaml-modules/letsencrypt/default.nix
+++ b/pkgs/development/ocaml-modules/letsencrypt/default.nix
@@ -14,11 +14,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "letsencrypt";
-  version = "2.1.0";
+  version = "2.1.1";
 
   src = fetchurl {
     url = "https://github.com/mmaker/ocaml-letsencrypt/releases/download/v${finalAttrs.version}/letsencrypt-${finalAttrs.version}.tbz";
-    hash = "sha256-fBSPKtt8roTqhzBlpf9rDg5Y1ieC2lS6XQJNQGncUO0=";
+    hash = "sha256-jv/CxJFhqb4ouC7CvYMXHhVRmgpdlMPIwPYPAMt7Bts=";
   };
 
   buildInputs = [
diff --git a/pkgs/development/ocaml-modules/tls/default.nix b/pkgs/development/ocaml-modules/tls/default.nix
index 514a7d8bb273..b845d713c0f6 100644
--- a/pkgs/development/ocaml-modules/tls/default.nix
+++ b/pkgs/development/ocaml-modules/tls/default.nix
@@ -21,11 +21,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "tls";
-  version = "2.1.2";
+  version = "2.1.3";
 
   src = fetchurl {
     url = "https://github.com/mirleft/ocaml-tls/releases/download/v${finalAttrs.version}/tls-${finalAttrs.version}.tbz";
-    hash = "sha256-1RlAWHvOlHXJd8WWkEyBedzXhNnvbdmv4+Y0zKlAyfM=";
+    hash = "sha256-kNBOBvogamm10TewF+URwUG5WeXHkp58uKFRVTIkej8=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/x509/default.nix b/pkgs/development/ocaml-modules/x509/default.nix
index 420fd91d628f..2d0a03451478 100644
--- a/pkgs/development/ocaml-modules/x509/default.nix
+++ b/pkgs/development/ocaml-modules/x509/default.nix
@@ -19,11 +19,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "x509";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchurl {
     url = "https://github.com/mirleft/ocaml-x509/releases/download/v${finalAttrs.version}/x509-${finalAttrs.version}.tbz";
-    hash = "sha256-trFZ3Fa6RcNzAn8g5gd5te+Nb7eFTotCio3Zr+FAylU=";
+    hash = "sha256-SD9SkJah/O3D+YJ7gmgZ1qKU+Xq6CPkD62v4n7D2FnQ=";
   };
 
   checkInputs = [ alcotest ];
