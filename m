From: "Ruud van Asseldonk" <dev@ruuda.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nsd: 4.15.0 -> 4.15.1
Date: Wed, 02 Sep 2026 16:36:07 +0000
Message-ID: <559204.patch.e7abad2faa3e@nixpkgs.nixlore.dev>
In-Reply-To: <559204@nixpkgs.nixlore.dev>
References: <559204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559204/commits/e7abad2faa3e5bfd7f66889949196add1236362a
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes fixes for CVE-2026-18664, CVE-2026-18916, CVE-2026-19401, and
CVE-2026-19538.
---
 pkgs/by-name/ns/nsd/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ns/nsd/package.nix b/pkgs/by-name/ns/nsd/package.nix
index a49d4809dbfb..8df9ab8cf2b0 100644
--- a/pkgs/by-name/ns/nsd/package.nix
+++ b/pkgs/by-name/ns/nsd/package.nix
@@ -33,23 +33,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nsd";
-  version = "4.15.0";
+  version = "4.15.1";
 
   src = fetchurl {
     url = "https://www.nlnetlabs.nl/downloads/nsd/nsd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-hPG+4ukqna20HZXsxkET5NPe+GIk3ndM2SADrdjE9XA=";
+    hash = "sha256-zkHhMxfTXXpbPzRgVIdCk5GkHsp3sgBu3RHpRTQyxgk=";
   };
 
-  patches = [
-    # https://github.com/NLnetLabs/nsd/pull/495 -- Without this patch, the build
-    # breaks with { openssl = libressl; bind8Stats = true; }. The patch will be
-    # included in 4.15.1, so we can drop it here on the next update.
-    (fetchurl {
-      url = "https://github.com/NLnetLabs/nsd/commit/15cf8736e3bfa0fd8f426b13637c44e638fa0d40.patch";
-      hash = "sha256-JVazJ83U80ASZypjic0epE92PZd3F1yi8UU6EapdW5U=";
-    })
-  ];
-
   nativeBuildInputs = [
     pkg-config
     removeReferencesTo
