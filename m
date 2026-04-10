From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _389-ds-base: add patch to fix CVE-2025-14905
Date: Fri, 10 Apr 2026 07:04:19 +0000
Message-ID: <508544.patch.897cb09ddf3d@nixpkgs.nixlore.dev>
In-Reply-To: <508544@nixpkgs.nixlore.dev>
References: <508544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508544/commits/897cb09ddf3d6ba5708ec5aa7bc70b564e5cf4d6
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch is in the tree but has not yet been included in a release.
---
 pkgs/by-name/_3/_389-ds-base/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/_3/_389-ds-base/package.nix b/pkgs/by-name/_3/_389-ds-base/package.nix
index dd2da0d95d65..6c7b14d59505 100644
--- a/pkgs/by-name/_3/_389-ds-base/package.nix
+++ b/pkgs/by-name/_3/_389-ds-base/package.nix
@@ -58,6 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-trzY/fDH3rs66DWbWI+PY46tIC9ShuVqspMHqEEKZYA=";
     })
     ./0001-remove-hard-coded-vendor-paths.patch
+    (fetchpatch {
+      # https://github.com/389ds/389-ds-base/security/advisories/GHSA-4qwg-c5j2-q4hp
+      name = "CVE-2025-14905.patch";
+      url = "https://github.com/389ds/389-ds-base/commit/2e424110def2e3998f6045e136fb0d43f47b7f5a.patch";
+      hash = "sha256-ItxG0bnuNPWLClL677rChTDvDWXxJ2L6ygx4VY2v80w=";
+    })
   ];
 
   cargoRoot = "src";
