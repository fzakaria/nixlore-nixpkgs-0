From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.httpcats:_0.3.2_=E2=86=92_0.3.3?=
Date: Thu, 01 Oct 2026 04:54:08 +0000
Message-ID: <568886.patch.64230e6058a9@nixpkgs.nixlore.dev>
In-Reply-To: <568886@nixpkgs.nixlore.dev>
References: <568886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568886/commits/64230e6058a90430f95f71c9ffa4ea1a8be6d919
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/httpcats/default.nix        |  7 ++-----
 .../ocaml-modules/httpcats/x509-1_2.patch     | 21 -------------------
 2 files changed, 2 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/httpcats/x509-1_2.patch

diff --git a/pkgs/development/ocaml-modules/httpcats/default.nix b/pkgs/development/ocaml-modules/httpcats/default.nix
index 4e38dedb5859..ef7e3e2b5407 100644
--- a/pkgs/development/ocaml-modules/httpcats/default.nix
+++ b/pkgs/development/ocaml-modules/httpcats/default.nix
@@ -18,16 +18,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "httpcats";
-  version = "0.3.2";
+  version = "0.3.3";
 
   src = fetchurl {
     url = "https://github.com/robur-coop/httpcats/releases/download/v${finalAttrs.version}/httpcats-${finalAttrs.version}.tbz";
-    hash = "sha256-n0InZn+7jaDbf3WaMACdh3DPMfkfewmkcXQAVfR81rg=";
+    hash = "sha256-4H7Mbtmunb9a4k9//MQ5NX034+/idIxNTg3K1zLqNxI=";
   };
 
-  # Fix tests with x509 1.2
-  patches = [ ./x509-1_2.patch ];
-
   propagatedBuildInputs = [
     h2
     h1
diff --git a/pkgs/development/ocaml-modules/httpcats/x509-1_2.patch b/pkgs/development/ocaml-modules/httpcats/x509-1_2.patch
deleted file mode 100644
index fffb064dfc0f..000000000000
--- a/pkgs/development/ocaml-modules/httpcats/x509-1_2.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/test/test.ml b/test/test.ml
-index 3e49f87..88bb615 100644
---- a/test/test.ml
-+++ b/test/test.ml
-@@ -41,13 +41,14 @@ let server ?(port = 9451) handler =
- module Ca = struct
-   let prefix =
-     X509.Distinguished_name.
--      [ Relative_distinguished_name.singleton (CN "HTTPcats") ]
-+      [ Relative_distinguished_name.singleton (CN (Common_name.v "HTTPcats")) ]
- 
-   let cacert_dn =
-     X509.Distinguished_name.(
-       prefix
-       @ [
--          Relative_distinguished_name.singleton (CN "Ephemeral CA for httpcats")
-+          Relative_distinguished_name.singleton
-+            (CN (Common_name.v "Ephemeral CA for httpcats"))
-         ])
- 
-   let cacert_lifetime = Ptime.Span.v (365, 0L)
