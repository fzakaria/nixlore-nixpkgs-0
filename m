From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fetchurl/boot: precompute mirror lookups
Date: Sun, 26 Jul 2026 21:39:48 +0000
Message-ID: <546081.patch.540541e1ae5b@nixpkgs.nixlore.dev>
In-Reply-To: <546081@nixpkgs.nixlore.dev>
References: <546081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546081/commits/540541e1ae5b9f2c8f33b93d35f6cf91b2fd2675
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/boot.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchurl/boot.nix b/pkgs/build-support/fetchurl/boot.nix
index a04716430153..a2ad7785215b 100644
--- a/pkgs/build-support/fetchurl/boot.nix
+++ b/pkgs/build-support/fetchurl/boot.nix
@@ -1,11 +1,15 @@
 let
-  mirrors = import ./mirrors.nix;
   inherit (builtins)
     elemAt
     head
     isString
+    mapAttrs
     match
     ;
+
+  # Since <nix/fetchurl.nix> currently supports only one URI,
+  # use the first listed mirror.
+  mirrors = mapAttrs (_: head) (import ./mirrors.nix);
 in
 
 {
@@ -47,11 +51,10 @@ import <nix/fetchurl.nix> {
     ;
 
   url =
-    # Handle mirror:// URIs. Since <nix/fetchurl.nix> currently
-    # supports only one URI, use the first listed mirror.
+    # Handle mirror:// URIs.
     let
       url_ = handleUrl url;
       m = match "mirror://([a-z]+)/(.*)" url_;
     in
-    if m == null then url_ else head (mirrors.${head m}) + (elemAt m 1);
+    if m == null then url_ else mirrors.${head m} + (elemAt m 1);
 }
