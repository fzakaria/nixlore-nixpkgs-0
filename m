From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.dns:_10.2.6_=E2=86=92_10.2.7?=
Date: Tue, 03 Nov 2026 19:39:26 +0000
Message-ID: <582803.patch.729bb05774a3@nixpkgs.nixlore.dev>
In-Reply-To: <582803@nixpkgs.nixlore.dev>
References: <582803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582803/commits/729bb05774a3f757cb12b93a937643db85522c0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dns/certify.nix          | 2 ++
 pkgs/development/ocaml-modules/dns/client-miou-unix.nix | 8 --------
 pkgs/development/ocaml-modules/dns/client-mirage.nix    | 2 --
 pkgs/development/ocaml-modules/dns/default.nix          | 4 ++--
 pkgs/development/ocaml-modules/dns/mirage.nix           | 2 --
 pkgs/development/ocaml-modules/dns/resolver.nix         | 2 ++
 pkgs/development/ocaml-modules/dns/stub.nix             | 4 ----
 pkgs/development/ocaml-modules/dns/tsig.nix             | 2 ++
 8 files changed, 8 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dns/certify.nix b/pkgs/development/ocaml-modules/dns/certify.nix
index 609030c93fe0..a59b3f5aa1fa 100644
--- a/pkgs/development/ocaml-modules/dns/certify.nix
+++ b/pkgs/development/ocaml-modules/dns/certify.nix
@@ -13,6 +13,7 @@
   mirage-crypto-ec,
   lwt,
   tcpip,
+  ca-certs-nss,
 }:
 
 buildDunePackage {
@@ -34,6 +35,7 @@ buildDunePackage {
     mirage-crypto-ec
     lwt
     tcpip
+    ca-certs-nss
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/dns/client-miou-unix.nix b/pkgs/development/ocaml-modules/dns/client-miou-unix.nix
index a9aec24a6469..6aaa1c3d8d0c 100644
--- a/pkgs/development/ocaml-modules/dns/client-miou-unix.nix
+++ b/pkgs/development/ocaml-modules/dns/client-miou-unix.nix
@@ -2,11 +2,7 @@
   buildDunePackage,
   dns,
   dns-client,
-  domain-name,
-  ipaddr,
-  miou,
   tls-miou-unix,
-  happy-eyeballs,
   happy-eyeballs-miou-unix,
 }:
 
@@ -16,11 +12,7 @@ buildDunePackage {
 
   propagatedBuildInputs = [
     dns-client
-    domain-name
-    ipaddr
-    miou
     tls-miou-unix
-    happy-eyeballs
     happy-eyeballs-miou-unix
   ];
 
diff --git a/pkgs/development/ocaml-modules/dns/client-mirage.nix b/pkgs/development/ocaml-modules/dns/client-mirage.nix
index 6dc4920c0350..5601a3858b0f 100644
--- a/pkgs/development/ocaml-modules/dns/client-mirage.nix
+++ b/pkgs/development/ocaml-modules/dns/client-mirage.nix
@@ -2,7 +2,6 @@
   buildDunePackage,
   dns,
   dns-client,
-  lwt,
   mirage-sleep,
   mirage-mtime,
   mirage-ptime,
@@ -24,7 +23,6 @@ buildDunePackage {
     dns-client
     domain-name
     ipaddr
-    lwt
     mirage-crypto-rng
     mirage-sleep
     mirage-mtime
diff --git a/pkgs/development/ocaml-modules/dns/default.nix b/pkgs/development/ocaml-modules/dns/default.nix
index 157ccc5a96d5..de1c98d44493 100644
--- a/pkgs/development/ocaml-modules/dns/default.nix
+++ b/pkgs/development/ocaml-modules/dns/default.nix
@@ -18,13 +18,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "dns";
-  version = "10.2.6";
+  version = "10.2.7";
 
   minimalOCamlVersion = "4.13";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-dns/releases/download/v${finalAttrs.version}/dns-${finalAttrs.version}.tbz";
-    hash = "sha256-TD3yY91FlvhWNhX+NkTi+tWXi2aiaMPvNSCD1/7g/8g=";
+    hash = "sha256-d+TD0S8vG8QNaH5SQmIDEQeIMx2fgiAWQJvnYvx8cHE=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/dns/mirage.nix b/pkgs/development/ocaml-modules/dns/mirage.nix
index 87393d15c55f..fddf48ad7399 100644
--- a/pkgs/development/ocaml-modules/dns/mirage.nix
+++ b/pkgs/development/ocaml-modules/dns/mirage.nix
@@ -1,7 +1,6 @@
 {
   buildDunePackage,
   dns,
-  cstruct,
   ipaddr,
   lwt,
   tcpip,
@@ -13,7 +12,6 @@ buildDunePackage {
   inherit (dns) version src;
 
   propagatedBuildInputs = [
-    cstruct
     dns
     ipaddr
     lwt
diff --git a/pkgs/development/ocaml-modules/dns/resolver.nix b/pkgs/development/ocaml-modules/dns/resolver.nix
index d4ba0ba198ec..b4f2e2c36b2f 100644
--- a/pkgs/development/ocaml-modules/dns/resolver.nix
+++ b/pkgs/development/ocaml-modules/dns/resolver.nix
@@ -16,6 +16,7 @@
   tls-mirage,
   dnssec,
   ca-certs-nss,
+  grenier,
   alcotest,
 }:
 
@@ -41,6 +42,7 @@ buildDunePackage {
     tls
     tls-mirage
     ca-certs-nss
+    grenier
   ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/dns/stub.nix b/pkgs/development/ocaml-modules/dns/stub.nix
index 1ff852045e3b..ed451402e2ea 100644
--- a/pkgs/development/ocaml-modules/dns/stub.nix
+++ b/pkgs/development/ocaml-modules/dns/stub.nix
@@ -6,8 +6,6 @@
   dns-resolver,
   dns-tsig,
   dns-server,
-  duration,
-  randomconv,
   lwt,
   mirage-ptime,
   mirage-crypto-rng,
@@ -27,8 +25,6 @@ buildDunePackage {
     dns-resolver
     dns-tsig
     dns-server
-    duration
-    randomconv
     lwt
     mirage-ptime
     mirage-crypto-rng
diff --git a/pkgs/development/ocaml-modules/dns/tsig.nix b/pkgs/development/ocaml-modules/dns/tsig.nix
index 84481564bfb4..7cf94446ef01 100644
--- a/pkgs/development/ocaml-modules/dns/tsig.nix
+++ b/pkgs/development/ocaml-modules/dns/tsig.nix
@@ -3,6 +3,7 @@
   dns,
   digestif,
   base64,
+  eqaf,
   alcotest,
 }:
 
@@ -15,6 +16,7 @@ buildDunePackage {
     digestif
     dns
     base64
+    eqaf
   ];
 
   doCheck = true;
