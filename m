From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] pkgs/fetchurl: move sha256 condition higher up
Date: Mon, 16 Nov 2026 14:53:09 +0000
Message-ID: <589054.patch.db5035e57996@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/db5035e57996b3cf74fb04f5562697fe33dd72d8
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hash` and `sha256` are set the most frequently in nixpkgs, with hash
set 56k times, as opposed to the 43k times of sha256.
---
 pkgs/build-support/fetchurl/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 5995be6f0d69..19aa80517f38 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -245,6 +245,11 @@ lib.extendMkDerivation {
             outputHashAlgo = null;
             outputHash = hash;
           }
+        else if sha256 != "" && (hash == "" && outputHash == "" && sha1 == "" && sha512 == "") then
+          {
+            outputHashAlgo = "sha256";
+            outputHash = sha256;
+          }
         else if outputHash != "" && (hash == "" && sha1 == "" && sha256 == "" && sha512 == "") then
           if outputHashAlgo != "" then
             { inherit outputHashAlgo outputHash; }
@@ -255,11 +260,6 @@ lib.extendMkDerivation {
             outputHashAlgo = "sha512";
             outputHash = sha512;
           }
-        else if sha256 != "" && (hash == "" && outputHash == "" && sha1 == "" && sha512 == "") then
-          {
-            outputHashAlgo = "sha256";
-            outputHash = sha256;
-          }
         else if sha1 != "" && (hash == "" && outputHash == "" && sha256 == "" && sha512 == "") then
           {
             outputHashAlgo = "sha1";
