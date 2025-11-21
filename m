From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: Fix inputDerivation for __structuredAttrs (again?)
Date: Fri, 21 Nov 2025 23:49:04 +0000
Message-ID: <463882.patch.d2cc412f905d@nixpkgs.nixlore.dev>
In-Reply-To: <463882@nixpkgs.nixlore.dev>
References: <463882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463882/commits/d2cc412f905d42edc86dbae29a340d6f69eac303
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supposedly https://github.com/NixOS/nixpkgs/pull/368226 fixed it, but
either nobody actually tested it or older Nix versions were fine, but
all currently available Nix versions, including 2.24 and 2.32 complain
about it:

    building '/nix/store/9n4hwzk8s74n6cq8dlxa4qas9jchsbgc-inputDerivation.drv'...
    error: output '/nix/store/l3gmc01pwa42rzq9riv8wm3skzkm144r-inputDerivation' is not allowed to refer to the following paths:
             /nix/store/k5z8rkvj1fn1nrf05l5a86aflc5s1p6m-stdenv-linux
             /nix/store/l3gmc01pwa42rzq9riv8wm3skzkm144r-inputDerivation
             /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
             /nix/store/qsydfxm1vq6q9jac2kq3r8kn0xdmsldf-bash-5.3p3
             /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh

This commit fixes it (again?) and adds a regression test
---
 pkgs/stdenv/generic/make-derivation.nix | 21 +++++++++------------
 pkgs/test/stdenv/default.nix            |  4 ++++
 2 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 8ae991cb5366..d01e48f732ed 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -912,23 +912,20 @@ let
             ];
           }
           // (
-            let
-              sharedOutputChecks = {
-                # inputDerivation produces the inputs; not the outputs, so any
-                # restrictions on what used to be the outputs don't serve a purpose
-                # anymore.
+            # inputDerivation produces the inputs; not the outputs, so any
+            # restrictions on what used to be the outputs don't serve a purpose
+            # anymore.
+            if __structuredAttrs then
+              {
+                outputChecks = { };
+              }
+            else
+              {
                 allowedReferences = null;
                 allowedRequisites = null;
                 disallowedReferences = [ ];
                 disallowedRequisites = [ ];
-              };
-            in
-            if __structuredAttrs then
-              {
-                outputChecks.out = sharedOutputChecks;
               }
-            else
-              sharedOutputChecks
           )
         );
 
diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
index cf09258d6fbc..7688b39b5aa7 100644
--- a/pkgs/test/stdenv/default.nix
+++ b/pkgs/test/stdenv/default.nix
@@ -355,6 +355,10 @@ in
         touch $out
       '';
 
+  test-inputDerivation-structured = (stdenv.mkDerivation {
+    __structuredAttrs = true;
+  }).inputDerivation;
+
   test-prepend-append-to-var = testPrependAndAppendToVar {
     name = "test-prepend-append-to-var";
     stdenv' = bootStdenv;
