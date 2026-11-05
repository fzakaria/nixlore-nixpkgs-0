From: "Peter Bittner" <peter@painless.software>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recordly: build with default Node.js
Date: Thu, 05 Nov 2026 10:47:14 +0000
Message-ID: <583571.patch.0d655aad0a62@nixpkgs.nixlore.dev>
In-Reply-To: <583571@nixpkgs.nixlore.dev>
References: <583571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583571/commits/0d655aad0a62a37f9123cc3dc31005a61098ddb5
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Node.js 22 reaches its end of life in April 2027, before the Nixpkgs
26.11 release stops being supported. Recordly only needs Node.js to build
the application, and it builds fine with the current default version, so
the package no longer asks for the older one.

Tracking: #581880
---
 pkgs/by-name/re/recordly/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/re/recordly/package.nix b/pkgs/by-name/re/recordly/package.nix
index 9d9e1c22b8d7..cc4a804a058b 100644
--- a/pkgs/by-name/re/recordly/package.nix
+++ b/pkgs/by-name/re/recordly/package.nix
@@ -13,7 +13,6 @@
   makeDesktopItem,
   makeWrapper,
   nix-update-script,
-  nodejs_22,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "recordly";
@@ -26,8 +25,6 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-2vyaSpyfjQA8p9sfw5Gksj5jDTGKWu31FDLiPW9F+ow=";
   };
 
-  nodejs = nodejs_22;
-
   __structuredAttrs = true;
 
   npmDepsHash = "sha256-GvW+VOaRyWVd2MMu9VRVQIktswGgeFJFpQVM5U+2PCw=";
