From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umami: patch for GHSA-vhf9-rcmp-v5fc/CVE-2026-138445
Date: Mon, 30 Nov 2026 22:44:36 +0000
Message-ID: <595826.patch.c560eb11ee40@nixpkgs.nixlore.dev>
In-Reply-To: <595826@nixpkgs.nixlore.dev>
References: <595826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595826/commits/c560eb11ee403355838327976d76ed385aa8345f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has not yet released a version with the patch.

Closes #595548

(cherry picked from commit ba67aa29f41274aa7e48bb2b44940c9e0e9a829a)
---
 pkgs/by-name/um/umami/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index 21d5492b6a50..a98121999b94 100644
--- a/pkgs/by-name/um/umami/package.nix
+++ b/pkgs/by-name/um/umami/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  fetchpatch2,
   fetchurl,
   inter,
   makeWrapper,
@@ -104,6 +105,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-W3y4o5Jre/3VjhxRD2UJHSaLrBlEji9slhL732MEiOE=";
   };
 
+  patches = [
+    # https://github.com/umami-software/umami/security/advisories/GHSA-vhf9-rcmp-v5fc
+    # CVE-2026-138445
+    (fetchpatch2 {
+      name = "CVE-2026-138445.patch";
+      url = "https://github.com/umami-software/umami/commit/98937e71bd776a44c58190051a58cdac811a5daf.patch?full_index=1";
+      hash = "sha256-+kz+GSmh1uZ2DmAR/cJwxq65EtR0jSdk9eeS8t8Z3uc=";
+    })
+  ];
+
   postPatch = ''
     # Umami uses next/font/google, which tries to download from Google Fonts at build time.
     # Replace that code with a copy of the required font(s) from nixpkgs instead.
