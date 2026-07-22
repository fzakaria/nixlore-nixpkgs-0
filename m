From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcmtk: patch CVE-2026-5663
Date: Wed, 22 Jul 2026 18:51:31 +0000
Message-ID: <544640.patch.b427576fe206@nixpkgs.nixlore.dev>
In-Reply-To: <544640@nixpkgs.nixlore.dev>
References: <544640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544640/commits/b427576fe206cf9116ccf8ac4a8e5f28e0df2afe
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport upstream commit edbb085e using Debian's 3.6.9-compatible patch, which sanitizes values substituted into storescp execution hooks to prevent remote command injection.

(cherry picked from commit a6e06b6c68476230c7ae99f8dc2b5106c55c26f6)

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/by-name/dc/dcmtk/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/dc/dcmtk/package.nix b/pkgs/by-name/dc/dcmtk/package.nix
index ce9865b7e472..256d0a109ae8 100644
--- a/pkgs/by-name/dc/dcmtk/package.nix
+++ b/pkgs/by-name/dc/dcmtk/package.nix
@@ -26,6 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
   # The following patches are taken from the Debian package
   # See https://salsa.debian.org/med-team/dcmtk
   patches = [
+    # Backport of upstream commit edbb085e for 3.6.9; remove when updating past 3.7.0.
+    (fetchurl {
+      name = "CVE-2026-5663.patch";
+      url = "https://salsa.debian.org/med-team/dcmtk/-/raw/debian/3.6.9-5%2Bdeb13u1/debian/patches/0016-CVE-2026-5663.patch";
+      hash = "sha256-o8k+ns+O2qECL2i4upSRIpDD8rXDhmjkwjp4kC/rv8Y=";
+    })
     (fetchurl {
       url = "https://salsa.debian.org/med-team/dcmtk/-/raw/debian/3.6.9-4/debian/patches/01_dcmtk_3.6.0-1.patch";
       hash = "sha256-kDEZvPqcF8+PYID24srMoPSBPltmnGiJ67LHsLVcPYM=";
