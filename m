From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stdenv/check-meta: drop isMarkedBroken in favour of auto problems
Date: Fri, 28 Aug 2026 13:25:00 +0000
Message-ID: <557381.patch.2ff9e8428026@nixpkgs.nixlore.dev>
In-Reply-To: <557381@nixpkgs.nixlore.dev>
References: <557381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557381/commits/2ff9e8428026f929f693e6b78046c8b835f20cb4
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some time we've had the meta.problems automatic problems detect
brokenness of a package (same logic; looking at meta.broken) but also
kept the "legacy" code to propagate the information into the final meta
attrset. Since we already have the problems information as part of the
commonMeta implementation we can make use of that to propagate the
field. We now only have one implementation for the broken attribute.
Yay.
---
 pkgs/stdenv/generic/check-meta.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 24e08ca8295a..724e8b8ccac4 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -136,8 +136,6 @@ let
 
   hasUnfreeLicense = attrs: attrs ? meta.license && isUnfree attrs.meta.license;
 
-  isMarkedBroken = attrs: attrs.meta.broken or false;
-
   # Logical inversion of meta.availableOn for hostPlatform
   hasUnsupportedPlatform =
     if allowUnsupportedSystem then
@@ -607,7 +605,7 @@ let
 
       # Expose the result of the checks for everyone to see.
       unfree = hasUnfreeLicense attrs;
-      broken = isMarkedBroken attrs || hasProblemKind "broken";
+      broken = hasProblemKind "broken";
       unsupported = hasUnsupportedPlatform' attrs;
       insecure = isMarkedInsecure attrs;
 
