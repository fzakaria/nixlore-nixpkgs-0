From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] pkgs/fetchurl: inline variable
Date: Mon, 16 Nov 2026 14:53:06 +0000
Message-ID: <589054.patch.9c5f8a7890e4@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/9c5f8a7890e4989887a0317813d4e7fbb1498656
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 0fff1c5861e0..c8e8c6dad2de 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -220,7 +220,7 @@ lib.extendMkDerivation {
     }@args:
 
     let
-      preRewriteUrls =
+      urls_ = rewriteAllUrls (
         if urls == [ ] && url != "" then
           (
             if isString url then [ url ] else throw "`url` is not a string: ${lib.generators.toPretty { } urls}"
@@ -228,9 +228,8 @@ lib.extendMkDerivation {
         else if urls != [ ] && url == "" then
           (if isList urls then urls else throw "`urls` is not a list: ${lib.generators.toPretty { } urls}")
         else
-          throw "fetchurl requires either `url` or `urls` to be set: ${lib.generators.toPretty { } args}";
-
-      urls_ = rewriteAllUrls preRewriteUrls;
+          throw "fetchurl requires either `url` or `urls` to be set: ${lib.generators.toPretty { } args}"
+      );
 
       hash_ =
         if
