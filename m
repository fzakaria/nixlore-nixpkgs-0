From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pango: silence set but unused global error with Clang 23
Date: Wed, 25 Nov 2026 15:33:06 +0000
Message-ID: <593134.patch.0f5b950f199a@nixpkgs.nixlore.dev>
In-Reply-To: <593134@nixpkgs.nixlore.dev>
References: <593134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593134/commits/0f5b950f199a00f144f20012e4403046bfaaacf3
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pango/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pa/pango/package.nix b/pkgs/by-name/pa/pango/package.nix
index 37ed244348d4..082cea9763f5 100644
--- a/pkgs/by-name/pa/pango/package.nix
+++ b/pkgs/by-name/pa/pango/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch2,
   pkg-config,
   cairo,
   harfbuzz,
@@ -47,7 +48,13 @@ stdenv.mkDerivation (finalAttrs: {
     # Fix incompatible pointer type error with Clang 22 when building CoreText support.
     # Upstream MR: https://gitlab.gnome.org/GNOME/pango/-/merge_requests/947
     ./coretext-fix-incompatible-pointer-type-error-with-clang.patch
+    # Fix build failure with Clang 23.
+    (fetchpatch2 {
+      url = "https://gitlab.gnome.org/GNOME/pango/-/commit/919d0b32c02a7d0aa9739473349c73ac5f63ec10.diff";
+      hash = "sha256-AIXWouZauj9ETjsbnY7jBPszkcT3mZOMxP2Q/2GyNsU=";
+    })
   ];
+
   depsBuildBuild = [
     pkg-config
   ];
