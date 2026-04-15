From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rollo-printer: use pkg-config instead of native cups
Date: Wed, 15 Apr 2026 15:32:49 +0000
Message-ID: <510328.patch.083c6600a260@nixpkgs.nixlore.dev>
In-Reply-To: <510328@nixpkgs.nixlore.dev>
References: <510328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510328/commits/083c6600a2607a6aa733c4a1905a8287b81e84e6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configure looks for CUPS via pkg-config first and only falls back to
cups-config. With strictDeps the build-platform cups-config leaks
build-platform -I/-L flags into the cross build (ld warns about
"skipping incompatible libcups.so" and only links because the cc-wrapper
adds the host cups via NIX_LDFLAGS). The cross-aware pkg-config wrapper
picks up the host cups.pc directly, so cups no longer needs to be a
native input.

(cherry picked from commit 6f33da558e1560114c483541526646a53385b658)
---
 pkgs/by-name/ro/rollo-printer/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rollo-printer/package.nix b/pkgs/by-name/ro/rollo-printer/package.nix
index a6fde4edb3f1..297c4ebe86b5 100644
--- a/pkgs/by-name/ro/rollo-printer/package.nix
+++ b/pkgs/by-name/ro/rollo-printer/package.nix
@@ -2,6 +2,7 @@
   cups,
   fetchurl,
   lib,
+  pkg-config,
   stdenv,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -13,10 +14,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-v61/5HY25cvhVbHF+dXOOGrDfZZzvvicJEy7MKTAG10=";
   };
 
-  nativeBuildInputs = [ cups ];
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ cups ];
 
+  # configure unconditionally derives CUPS_DATADIR/CUPS_SERVERBIN from
+  # pkg-config, which points into the cups store path; override at make time
+  # so the filter and PPD are installed into $out instead.
   makeFlags = [
     "CUPS_DATADIR=${placeholder "out"}/share/cups"
     "CUPS_SERVERBIN=${placeholder "out"}/lib/cups"
