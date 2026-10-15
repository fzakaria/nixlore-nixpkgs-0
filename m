From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses.helpers: handle string and list licenses correctly
Date: Thu, 15 Oct 2026 09:11:45 +0000
Message-ID: <574361.patch.f132ef03a021@nixpkgs.nixlore.dev>
In-Reply-To: <574361@nixpkgs.nixlore.dev>
References: <574361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574361/commits/f132ef03a021e0863c2cb2438caefc502d8ac88b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/helpers.nix | 40 ++++++++++++++++++++++++++++++++--------
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
index f4f844042eeb..144c08a4f992 100644
--- a/lib/licenses/helpers.nix
+++ b/lib/licenses/helpers.nix
@@ -6,10 +6,26 @@ let
     any
     elem
     optionalAttrs
+    isList
+    isString
     ;
+
+  inherit (lib.licenses) mkLicense;
+
   handleComplexProperty =
     evaluateSubProperty: AND: OR: license:
-    if license.licenseType == "compound" then
+    if isList license then
+      AND evaluateSubProperty license
+    # TODO: Returning free in the case of a string is a bug that should be fixed.
+    # In a previous implementation of this function the function body
+    # was `licenses: lib.lists.any (l: !l.free or true) licenses;`
+    # which always evaluates to `!true` for strings.
+    else if isString license then
+      evaluateSubProperty (mkLicense {
+        shortName = license;
+        deprecated = true;
+      })
+    else if license.licenseType == "compound" then
       if license.operator == "OR" then
         OR evaluateSubProperty license.licenses
       else if license.operator == "AND" then
@@ -21,7 +37,7 @@ let
     else if license.licenseType == "plus" then
       evaluateSubProperty license.license
     else
-      throw "Unknown license type or legacy license";
+      evaluateSubProperty (mkLicense license);
 in
 rec {
   /**
@@ -61,7 +77,10 @@ rec {
       evaluateComplexProperty = handleComplexProperty (evaluateProperty predicate permissive) AND OR;
     in
     license:
-    if license.licenseType == "simple" then predicate license else evaluateComplexProperty license;
+    if license.licenseType or null == "simple" then
+      predicate license
+    else
+      evaluateComplexProperty license;
 
   /**
     Evaluate a license expression for a given property name. The property must
@@ -101,7 +120,10 @@ rec {
       evaluateComplexProperty = handleComplexProperty (evaluateNamedProperty name permissive) AND OR;
     in
     license:
-    if license.licenseType == "simple" then license.${name} else evaluateComplexProperty license;
+    if license.licenseType or null == "simple" then
+      license.${name}
+    else
+      evaluateComplexProperty license;
 
   /**
     Check whether a license expression is free.
@@ -211,16 +233,18 @@ rec {
         x:
         if x.licenseType == "compound" || x.licenseType == "exception" then "(${toSPDX x})" else toSPDX x;
     in
-    if license.licenseType == "simple" then
-      license.spdxId or "LicenseRef-nixos-${license.shortName}"
+    if isList license then
+      lib.concatMapStringsSep " AND " mkBracket license
+    else if isString license then
+      "LicenseRef-${license}"
     else if license.licenseType == "compound" then
-      lib.concatMapStringsSep " ${license.operator} " (x: mkBracket x) license.licenses
+      lib.concatMapStringsSep " ${license.operator} " mkBracket license.licenses
     else if license.licenseType == "exception" then
       "${mkBracket license.license} ${license.operator} ${mkBracket license.exception}"
     else if license.licenseType == "plus" then
       "${mkBracket license.license}${license.operator}"
     else
-      throw "Unknown license type";
+      license.spdxId or "LicenseRef-nixos-${license.shortName}";
 
   /**
     Create a license.
