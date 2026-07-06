From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] exiv2: fix Canon lens matching on i686
Date: Mon, 06 Jul 2026 15:25:09 +0000
Message-ID: <538986.patch.c95273033063@nixpkgs.nixlore.dev>
In-Reply-To: <538986@nixpkgs.nixlore.dev>
References: <538986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538986/commits/c952730330635c26cecc524092245fae90710984
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Round Canon lens focal lengths when comparing metadata with lens table
entries. On i686, float multiplication for teleconverter factors can
evaluate just below an integer, and truncating it makes valid lenses
print as Unknown Lens.

Fetch the merged upstream commit.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/by-name/ex/exiv2/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ex/exiv2/package.nix b/pkgs/by-name/ex/exiv2/package.nix
index 2baaf9a46804..3a21e9fca89f 100644
--- a/pkgs/by-name/ex/exiv2/package.nix
+++ b/pkgs/by-name/ex/exiv2/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   doxygen,
   gettext,
@@ -37,6 +38,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ESRiiBBckGIhnhSOMmcF/m1PYi2sLGv1xxE0b22nl5M=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-i686-lens-rounding.patch";
+      url = "https://github.com/Exiv2/exiv2/commit/7d25da6045556c8b9a81632cffd1bd2e2a9d0977.patch";
+      hash = "sha256-wA14qgkGIM7hvYRfv4+jPcMIbbr2oE9UvdaanVm4Sy0=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     doxygen
