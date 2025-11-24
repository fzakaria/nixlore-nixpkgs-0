From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fetchurl: make executable and recursiveHash overridable via <pkgs>.overrideAttrs
Date: Mon, 24 Nov 2025 06:02:32 +0000
Message-ID: <464474.patch.648c60d89ce0@nixpkgs.nixlore.dev>
In-Reply-To: <464474@nixpkgs.nixlore.dev>
References: <464474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464474/commits/648c60d89ce04f19a61c40bca15cbbd65af56380
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index f6734c9a0abd..1d55a0ba1a5a 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -297,7 +297,8 @@ lib.extendMkDerivation {
         else
           "/no-cert-file.crt";
 
-      outputHashMode = if (recursiveHash || executable) then "recursive" else "flat";
+      outputHashMode =
+        if (finalAttrs.recursiveHash || finalAttrs.executable) then "recursive" else "flat";
 
       curlOpts = lib.warnIf (lib.isList curlOpts) (
         let
@@ -324,6 +325,7 @@ lib.extendMkDerivation {
         executable
         mirrorsFile
         postFetch
+        recursiveHash
         showURLs
         ;
 
