From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv/check-meta: always use the license checks from `lib.licenses`
Date: Thu, 12 Nov 2026 11:06:25 +0000
Message-ID: <587130.patch.c43542472681@nixpkgs.nixlore.dev>
In-Reply-To: <587130@nixpkgs.nixlore.dev>
References: <587130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587130/commits/c43542472681928dbbd51ecb8e0c3546094fdb7d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 30 ++----------------------------
 1 file changed, 2 insertions(+), 28 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 42bffbc33de4..303f8338684d 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -100,16 +100,7 @@ let
     let
       containsListLicenses = containsLicenses list;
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
+    attrs: attrs ? meta.license && containsListLicenses attrs.meta.license;
 
   hasAllowlistedLicense = hasListedLicense allowlist;
 
@@ -118,24 +109,7 @@ let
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
