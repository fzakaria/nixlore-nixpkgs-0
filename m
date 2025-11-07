From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchurl: fix overrideAttrs working as expect with hash
Date: Fri, 07 Nov 2025 15:11:21 +0000
Message-ID: <459487.patch.f722841e75d2@nixpkgs.nixlore.dev>
In-Reply-To: <459487@nixpkgs.nixlore.dev>
References: <459487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459487/commits/f722841e75d2047ee3917a11985bf502695bddf8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following example did not work before and does with this change:

(fetchurl {
  url = "...";
  hash = "sha256-..."
}).overrideAttrs (_: {
  hash = lib.fakeHash;
}
---
 pkgs/build-support/fetchurl/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 5ffb70e3a9f8..3573a4e9e2c3 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -190,7 +190,7 @@ lib.extendMkDerivation {
         if hash != "" then
           {
             outputHashAlgo = null;
-            outputHash = hash;
+            outputHash = finalAttrs.hash;
           }
         else if outputHash != "" then
           if outputHashAlgo != "" then
@@ -200,17 +200,17 @@ lib.extendMkDerivation {
         else if sha512 != "" then
           {
             outputHashAlgo = "sha512";
-            outputHash = sha512;
+            outputHash = finalAttrs.sha512;
           }
         else if sha256 != "" then
           {
             outputHashAlgo = "sha256";
-            outputHash = sha256;
+            outputHash = finalAttrs.sha256;
           }
         else if sha1 != "" then
           {
             outputHashAlgo = "sha1";
-            outputHash = sha1;
+            outputHash = finalAttrs.sha1;
           }
         else if cacert != null then
           {
@@ -261,6 +261,14 @@ lib.extendMkDerivation {
       # New-style output content requirements.
       inherit (hash_) outputHashAlgo outputHash;
 
+      # Make overrideAttrs behave as expected
+      inherit
+        hash
+        sha1
+        sha256
+        sha512
+        ;
+
       # Disable TLS verification only when we know the hash and no credentials are
       # needed to access the resource
       SSL_CERT_FILE =
