From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] calibre: apply fix for CVE-2026-25636
Date: Mon, 16 Feb 2026 12:12:54 +0000
Message-ID: <491013.patch.7b376710fc69@nixpkgs.nixlore.dev>
In-Reply-To: <491013@nixpkgs.nixlore.dev>
References: <491013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491013/commits/7b376710fc6923f6c0c5bc669e2b642b729a1a71
X-GitHub-Login: Goldmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to 9.2 is not an option as it requires Python 3.14.

CVE: https://nvd.nist.gov/vuln/detail/CVE-2026-25636
Upstream advisory: https://github.com/kovidgoyal/calibre/security/advisories/GHSA-8r26-m7j5-hm29
Nix security tracking issue: https://tracker.security.nixos.org/issues/NIXPKGS-2026-0160

Fixes #488052

(cherry picked from commit 27061c4fcb7ec61003f05c834a6ec902cdae299b)
---
 pkgs/by-name/ca/calibre/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 9e8cbc4d67d6..9fde18aae416 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -61,6 +61,22 @@ stdenv.mkDerivation (finalAttrs: {
         url = "https://github.com/debian-calibre/calibre/raw/refs/tags/debian/${finalAttrs.version}+${debian-source}/debian/patches/hardening/0007-Hardening-Qt-code.patch";
         hash = "sha256-lKp/omNicSBiQUIK+6OOc8ysM6LImn5GxWhpXr4iX+U=";
       })
+      # Fix CVE-2026-25636
+      # http://tracker.security.nixos.org/issues/NIXPKGS-2026-0160
+      # https://github.com/NixOS/nixpkgs/issues/488052
+      # Fixed upstream in 9.1.0.
+      #
+      # Both patches appear to be needed to fix the CVE.
+      (fetchpatch {
+        name = "CVE-2026-25636.1.patch";
+        url = "https://github.com/kovidgoyal/calibre/commit/267bfd34020a4f297c2de9cc0cde50ebe5d024d4.patch";
+        hash = "sha256-5CKlJG0e0v/VXiIeAqiByThRgMs+gwRdgOzPHupB8A8=";
+      })
+      (fetchpatch {
+        name = "CVE-2026-25636.2.patch";
+        url = "https://github.com/kovidgoyal/calibre/commit/9484ea82c6ab226c18e6ca5aa000fa16de598726.patch";
+        hash = "sha256-hpWFSQXyOAVRqou0v+5oT5zIrBbyP2Uv2z1Vg811ZG0=";
+      })
     ]
     ++ lib.optional (!unrarSupport) ./dont_build_unrar_plugin.patch;
 
