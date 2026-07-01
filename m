From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: revert accursed curl patch from nix too
Date: Wed, 01 Jul 2026 00:03:38 +0000
Message-ID: <537234.patch.78abbcee5c5a@nixpkgs.nixlore.dev>
In-Reply-To: <537234@nixpkgs.nixlore.dev>
References: <537234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537234/commits/78abbcee5c5a050c5ae68c61a2d776294095b115
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix got affected less tragically than Lix. Symptoms include explosive
~~diarrhea~~ waiting on the first download to start. I have yet to root
cause this and why this is surfaced so infrequently and only in some cases.

See: b8366ce116010da7a7cba3451f9832397b29a20d
---
 pkgs/tools/package-management/nix/dependencies.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/package-management/nix/dependencies.nix b/pkgs/tools/package-management/nix/dependencies.nix
index ed5a63ce3ecf..8cc79235f87d 100644
--- a/pkgs/tools/package-management/nix/dependencies.nix
+++ b/pkgs/tools/package-management/nix/dependencies.nix
@@ -4,6 +4,7 @@ regular@{
   aws-sdk-cpp,
   fetchFromGitHub,
   pkgs,
+  curl,
 }:
 
 {
@@ -34,5 +35,12 @@ regular@{
       # only a stripped down version is built which takes a lot less resources to build
       requiredSystemFeatures = [ ];
     };
+
+    # curl_multi_wakeup is busted since https://github.com/NixOS/nixpkgs/pull/525953 and missed the wakeup (seems like) on first download enqueue?
+    curl = curl.overrideAttrs (prevAttrs: {
+      patches = lib.filter (
+        patch: !lib.strings.hasSuffix "fix-wakeup-consumption.patch" patch
+      ) prevAttrs.patches;
+    });
   };
 }
