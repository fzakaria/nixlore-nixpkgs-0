From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv/check-meta: always use the license checks from `lib.licenses`
Date: Thu, 15 Oct 2026 09:11:46 +0000
Message-ID: <574361.patch.aafc4bd3b487@nixpkgs.nixlore.dev>
In-Reply-To: <574361@nixpkgs.nixlore.dev>
References: <574361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574361/commits/aafc4bd3b4879ff1b7f8a29cc01ddead15480b89
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 32 +++---------------------------
 1 file changed, 3 insertions(+), 29 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index dfb37e866170..3d048c76214d 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -97,18 +97,9 @@ let
     assert areLicenseListsValid;
     list:
     let
-      containsListLicenses = containsLicenses list;
+      containsListLicense = containsLicenses list;
     in
-    attrs:
-    attrs ? meta.license
-    && (
-      if isList attrs.meta.license then
-        any (l: elem l list) attrs.meta.license
-      else if attrs.meta.license ? "licenseType" then
-        containsListLicenses attrs.meta.license
-      else
-        elem attrs.meta.license list
-    );
+    attrs: attrs ? meta.license && containsListLicense attrs.meta.license;
 
   hasAllowlistedLicense = hasListedLicense allowlist;
 
@@ -117,24 +108,7 @@ let
   allowUnsupportedSystem =
     config.allowUnsupportedSystem || getEnv "NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM" == "1";
 
-  isUnfree =
-    licenses:
-    # ? is non-strict in its type, so it doubles as performing an isAttrs check
-    if licenses ? licenseType then
-      !(isFree licenses)
-    else if isAttrs licenses then
-      !(licenses.free or true)
-    # TODO: Returning false in the case of a string is a bug that should be fixed.
-    # In a previous implementation of this function the function body
-    # was `licenses: lib.lists.any (l: !l.free or true) licenses;`
-    # which always evaluates to `!true` for strings.
-    else if isString licenses then
-      false
-    else
-      # on a list, check if any of the licenses weren't free (boolean AND)
-      any (l: !l.free or false) licenses;
-
-  hasUnfreeLicense = attrs: attrs ? meta.license && isUnfree attrs.meta.license;
+  hasUnfreeLicense = attrs: attrs ? meta.license && !(isFree attrs.meta.license);
 
   # Logical inversion of meta.availableOn for hostPlatform
   hasUnsupportedPlatform =
