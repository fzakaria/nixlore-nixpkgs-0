From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fetchurl/boot: partially apply match on mirrors
Date: Sun, 26 Jul 2026 21:39:49 +0000
Message-ID: <546081.patch.6666fdb99561@nixpkgs.nixlore.dev>
In-Reply-To: <546081@nixpkgs.nixlore.dev>
References: <546081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546081/commits/6666fdb9956177c084b445a5e00a808d19698330
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/boot.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchurl/boot.nix b/pkgs/build-support/fetchurl/boot.nix
index a2ad7785215b..f1fc181ac3b6 100644
--- a/pkgs/build-support/fetchurl/boot.nix
+++ b/pkgs/build-support/fetchurl/boot.nix
@@ -7,8 +7,9 @@ let
     match
     ;
 
-  # Since <nix/fetchurl.nix> currently supports only one URI,
-  # use the first listed mirror.
+  # Handle mirror:// URIs. Since <nix/fetchurl.nix> currently
+  # supports only one URI, use the first listed mirror.
+  matchMirror = match "mirror://([a-z]+)/(.*)";
   mirrors = mapAttrs (_: head) (import ./mirrors.nix);
 in
 
@@ -51,10 +52,9 @@ import <nix/fetchurl.nix> {
     ;
 
   url =
-    # Handle mirror:// URIs.
     let
       url_ = handleUrl url;
-      m = match "mirror://([a-z]+)/(.*)" url_;
+      m = matchMirror url_;
     in
     if m == null then url_ else mirrors.${head m} + (elemAt m 1);
 }
