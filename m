From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] check-meta.nix: fix check for license type attr
Date: Thu, 23 Apr 2026 07:49:16 +0000
Message-ID: <512665.patch.4e6ff9cb743b@nixpkgs.nixlore.dev>
In-Reply-To: <512665@nixpkgs.nixlore.dev>
References: <512665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512665/commits/4e6ff9cb743baf992787fed17887f5443aae59dc
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license type attribute is named `licenseType`, not `type`.

(cherry picked from commit ca779c6ddf41bf491408f3899f9f8b4143c0eb40)
---
 pkgs/stdenv/generic/check-meta.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 31a29393dfa1..a7566066c4db 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -84,7 +84,7 @@ let
     && (
       if isList attrs.meta.license then
         any (l: elem l list) attrs.meta.license
-      else if attrs.meta.license ? "type" then
+      else if attrs.meta.license ? "licenseType" then
         lib.licenses.containsLicenses list attrs.meta.license
       else
         elem attrs.meta.license list
@@ -101,7 +101,7 @@ let
 
   isUnfree =
     licenses:
-    if isAttrs licenses && licenses ? "type" then
+    if isAttrs licenses && licenses ? "licenseType" then
       !(lib.licenses.isFree licenses)
     else if isAttrs licenses then
       !licenses.free or true
