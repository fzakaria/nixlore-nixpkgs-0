From: "blokyk" <courvoisier.zoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/check-meta: mention allowUnfreePackages in help text
Date: Thu, 30 Jul 2026 11:32:31 +0000
Message-ID: <547375.patch.bd62c1e499f2@nixpkgs.nixlore.dev>
In-Reply-To: <547375@nixpkgs.nixlore.dev>
References: <547375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547375/commits/bd62c1e499f23424a74e96467c528c4052d5cbd6
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the other remediation_predicate user is allowNonSource, but that doesn't
have a *Packages option, so since adding one is _somewhat_ out-of-scope
of this change, i just created a separate remediation_list_or_predicate.
---
 pkgs/stdenv/generic/check-meta.nix   |  5 ++++-
 pkgs/stdenv/generic/remediations.nix | 27 +++++++++++++++++++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 69a8583a23cd..35b82d377e6e 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -67,6 +67,7 @@ let
     remediateOutputsToInstall
     remediate_allowlist
     remediate_predicate
+    remediate_list_or_predicate
     remediate_insecure
     getNameWithVersion
     ;
@@ -376,7 +377,9 @@ let
       {
         reason = "unfree";
         msg = "has an unfree license (‘${showLicense attrs.meta.license}’)";
-        remediation = remediate_allowlist "Unfree" (remediate_predicate "allowUnfreePredicate" attrs);
+        remediation = remediate_allowlist "Unfree" (
+          remediate_list_or_predicate "allowUnfreePackages" "allowUnfreePredicate" attrs
+        );
       }
     else if nonEmptyBlocklist && hasBlocklistedLicense attrs then
       {
diff --git a/pkgs/stdenv/generic/remediations.nix b/pkgs/stdenv/generic/remediations.nix
index 8a9e93ba29f0..6a89d38530df 100644
--- a/pkgs/stdenv/generic/remediations.nix
+++ b/pkgs/stdenv/generic/remediations.nix
@@ -81,6 +81,33 @@ in
         ];
       }
   '';
+  remediate_list_or_predicate =
+    listAttr: predicateAttr: pkg:
+    let
+      pkgName = getName pkg;
+      # split the blocked package's name into individual words so we can
+      # make a good "match against prefix" example in the error message
+      attrsWords = lib.splitStringBy (
+        prev: curr:
+        elem curr [
+          "-"
+          "_"
+          " "
+        ]
+      ) false pkgName;
+    in
+    ''
+
+      Alternatively, you can specify a list of individual packages to allow:
+        { nixpkgs.config.${listAttr} = [ "${pkgName}" ]; }
+
+      To get more control, you can configure a predicate to allow specific packages:
+        { nixpkgs.config.${predicateAttr} = pkg:
+            lib.hasPrefix "${lib.head attrsWords}" (lib.getName pkg)
+        }
+
+      Note: If both are set, a package will be accepted if it is allowed by at least one of these.
+    '';
   remediate_allowlist = allow_attr: rebuild_amendment: ''
     a) To temporarily allow ${remediation_phrase allow_attr}, you can use an environment variable
        for a single invocation of the nix tools.
