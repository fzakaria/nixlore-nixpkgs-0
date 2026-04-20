From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] check-meta.nix: fix check for license type attr
Date: Mon, 20 Apr 2026 00:50:05 +0000
Message-ID: <511610.patch.ca779c6ddf41@nixpkgs.nixlore.dev>
In-Reply-To: <511610@nixpkgs.nixlore.dev>
References: <511610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511610/commits/ca779c6ddf41bf491408f3899f9f8b4143c0eb40
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license type attribute is named `licenseType`, not `type`.
---
 pkgs/stdenv/generic/check-meta.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 6c3a49c4957c..e651e012d34e 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -90,7 +90,7 @@ let
       && (
         if isList attrs.meta.license then
           any (l: elem l list) attrs.meta.license
-        else if attrs.meta.license ? "type" then
+        else if attrs.meta.license ? "licenseType" then
           lib.licenses.containsLicenses list attrs.meta.license
         else
           elem attrs.meta.license list
@@ -105,7 +105,7 @@ let
 
   isUnfree =
     licenses:
-    if isAttrs licenses && licenses ? "type" then
+    if isAttrs licenses && licenses ? "licenseType" then
       !(lib.licenses.isFree licenses)
     else if isAttrs licenses then
       !(licenses.free or true)
