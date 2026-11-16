From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] pkgs/fetchurl: partially apply matches
Date: Mon, 16 Nov 2026 14:53:07 +0000
Message-ID: <589054.patch.8943e085da46@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/8943e085da46c715e6fa225f3558538a38969e5e
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index c8e8c6dad2de..94f2d02cdbd8 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -55,6 +55,9 @@ let
   # takes advantage of partial application for performance reasons
   hasAlgoPrefix = lib.genAttrs [ "sha256" "sha1" "sha512" ] hasPrefix;
 
+  matchColonInfix = match ".*:.*";
+  splitOnColon = match "([^:]+)[:](.*)";
+
   /**
     Resolve a URL against the available mirrors.
 
@@ -78,9 +81,12 @@ let
     A list of resolved URLs.
   */
   resolveUrl =
+    let
+      matchMirror = match "mirror://([[:alpha:]]+)/(.+)";
+    in
     url:
     let
-      mirrorSplit = match "mirror://([[:alpha:]]+)/(.+)" url;
+      mirrorSplit = matchMirror url;
       mirrorName = head mirrorSplit;
       mirrorList = mirrors."${mirrorName}" or (throw "unknown mirror:// site ${mirrorName}");
     in
@@ -279,8 +285,8 @@ lib.extendMkDerivation {
         else
           throw "fetchurl requires a hash for fixed-output derivation: ${lib.generators.toPretty { } urls_}";
 
-      finalHashHasColon = match ".*:.*" finalAttrs.hash != null;
-      finalHashColonMatch = match "([^:]+)[:](.*)" finalAttrs.hash;
+      finalHashHasColon = matchColonInfix finalAttrs.hash != null;
+      finalHashColonMatch = splitOnColon finalAttrs.hash;
     in
 
     derivationArgs
