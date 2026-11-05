From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "lib.licenses.helpers: handle string and list licenses correctly"
Date: Thu, 05 Nov 2026 17:49:29 +0000
Message-ID: <583700.patch.be0d2859ede9@nixpkgs.nixlore.dev>
In-Reply-To: <583700@nixpkgs.nixlore.dev>
References: <583700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583700/commits/be0d2859ede9dffc2c106823d23b7456fe9eaf7a
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/helpers.nix           | 40 ++++++------------------------
 pkgs/stdenv/generic/check-meta.nix | 32 +++++++++++++++++++++---
 2 files changed, 37 insertions(+), 35 deletions(-)

diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
index 144c08a4f992..f4f844042eeb 100644
--- a/lib/licenses/helpers.nix
+++ b/lib/licenses/helpers.nix
@@ -6,26 +6,10 @@ let
     any
     elem
     optionalAttrs
-    isList
-    isString
     ;
-
-  inherit (lib.licenses) mkLicense;
-
   handleComplexProperty =
     evaluateSubProperty: AND: OR: license:
-    if isList license then
-      AND evaluateSubProperty license
-    # TODO: Returning free in the case of a string is a bug that should be fixed.
-    # In a previous implementation of this function the function body
-    # was `licenses: lib.lists.any (l: !l.free or true) licenses;`
-    # which always evaluates to `!true` for strings.
-    else if isString license then
-      evaluateSubProperty (mkLicense {
-        shortName = license;
-        deprecated = true;
-      })
-    else if license.licenseType == "compound" then
+    if license.licenseType == "compound" then
       if license.operator == "OR" then
         OR evaluateSubProperty license.licenses
       else if license.operator == "AND" then
@@ -37,7 +21,7 @@ let
     else if license.licenseType == "plus" then
       evaluateSubProperty license.license
     else
-      evaluateSubProperty (mkLicense license);
+      throw "Unknown license type or legacy license";
 in
 rec {
   /**
@@ -77,10 +61,7 @@ rec {
       evaluateComplexProperty = handleComplexProperty (evaluateProperty predicate permissive) AND OR;
     in
     license:
-    if license.licenseType or null == "simple" then
-      predicate license
-    else
-      evaluateComplexProperty license;
+    if license.licenseType == "simple" then predicate license else evaluateComplexProperty license;
 
   /**
     Evaluate a license expression for a given property name. The property must
@@ -120,10 +101,7 @@ rec {
       evaluateComplexProperty = handleComplexProperty (evaluateNamedProperty name permissive) AND OR;
     in
     license:
-    if license.licenseType or null == "simple" then
-      license.${name}
-    else
-      evaluateComplexProperty license;
+    if license.licenseType == "simple" then license.${name} else evaluateComplexProperty license;
 
   /**
     Check whether a license expression is free.
@@ -233,18 +211,16 @@ rec {
         x:
         if x.licenseType == "compound" || x.licenseType == "exception" then "(${toSPDX x})" else toSPDX x;
     in
-    if isList license then
-      lib.concatMapStringsSep " AND " mkBracket license
-    else if isString license then
-      "LicenseRef-${license}"
+    if license.licenseType == "simple" then
+      license.spdxId or "LicenseRef-nixos-${license.shortName}"
     else if license.licenseType == "compound" then
-      lib.concatMapStringsSep " ${license.operator} " mkBracket license.licenses
+      lib.concatMapStringsSep " ${license.operator} " (x: mkBracket x) license.licenses
     else if license.licenseType == "exception" then
       "${mkBracket license.license} ${license.operator} ${mkBracket license.exception}"
     else if license.licenseType == "plus" then
       "${mkBracket license.license}${license.operator}"
     else
-      license.spdxId or "LicenseRef-nixos-${license.shortName}";
+      throw "Unknown license type";
 
   /**
     Create a license.
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 20b9528fbd4f..69a8583a23cd 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -98,9 +98,18 @@ let
     assert areLicenseListsValid;
     list:
     let
-      containsListLicense = containsLicenses list;
+      containsListLicenses = containsLicenses list;
     in
-    attrs: attrs ? meta.license && containsListLicense attrs.meta.license;
+    attrs:
+    attrs ? meta.license
+    && (
+      if isList attrs.meta.license then
+        any (l: elem l list) attrs.meta.license
+      else if attrs.meta.license ? "licenseType" then
+        containsListLicenses attrs.meta.license
+      else
+        elem attrs.meta.license list
+    );
 
   hasAllowlistedLicense = hasListedLicense allowlist;
 
@@ -109,7 +118,24 @@ let
   allowUnsupportedSystem =
     config.allowUnsupportedSystem || getEnv "NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM" == "1";
 
-  hasUnfreeLicense = attrs: attrs ? meta.license && !(isFree attrs.meta.license);
+  isUnfree =
+    licenses:
+    # ? is non-strict in its type, so it doubles as performing an isAttrs check
+    if licenses ? licenseType then
+      !(isFree licenses)
+    else if isAttrs licenses then
+      !(licenses.free or true)
+    # TODO: Returning false in the case of a string is a bug that should be fixed.
+    # In a previous implementation of this function the function body
+    # was `licenses: lib.lists.any (l: !l.free or true) licenses;`
+    # which always evaluates to `!true` for strings.
+    else if isString licenses then
+      false
+    else
+      # on a list, check if any of the licenses weren't free (boolean AND)
+      any (l: !l.free or false) licenses;
+
+  hasUnfreeLicense = attrs: attrs ? meta.license && isUnfree attrs.meta.license;
 
   # Logical inversion of meta.availableOn for hostPlatform
   hasUnsupportedPlatform =
