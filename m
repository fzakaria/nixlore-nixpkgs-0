From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] chipass: fix build with botan3 3.14
Date: Thu, 05 Nov 2026 08:50:02 +0000
Message-ID: <583520.patch.5dd033fc88f9@nixpkgs.nixlore.dev>
In-Reply-To: <583520@nixpkgs.nixlore.dev>
References: <583520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583520/commits/5dd033fc88f911adc7a3d84e20495db3e0d4fe99
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Botan 3.14 randomizes ECDSA signatures by default, which breaks the
hardcoded signatures in TestPasskeys. Backport the upstream fix from
main that requests RFC 6979 deterministic signatures again on
Botan >= 3.14, restoring the previous behaviour.

Assisted-by: Claude Code (claude-opus-5-5)
Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/ch/chipass/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ch/chipass/package.nix b/pkgs/by-name/ch/chipass/package.nix
index 77a891a1f838..c221007624d9 100644
--- a/pkgs/by-name/ch/chipass/package.nix
+++ b/pkgs/by-name/ch/chipass/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromCodeberg,
+  fetchpatch,
 
   appstream,
   asciidoctor,
@@ -60,6 +61,19 @@ stdenv.mkDerivation (finalAttrs: {
   # Remove on next version bump.
   patches = [
     ./0001-fix_qt6_keypad_removal.patch
+    # Botan 3.14 randomizes ECDSA signatures by default, which breaks
+    # TestPasskeys' hardcoded signatures; request RFC 6979 signatures again.
+    # Backported from main, remove on next version bump.
+    (fetchpatch {
+      name = "botan-3.14-deterministic-ecdsa.patch";
+      url = "https://codeberg.org/ChiPass/ChiPass/commit/61e8d48334e9f840ea49737b58417fe1f273d8da.patch";
+      hash = "sha256-+gPXFxBPOB3Xb1yhoO6fz3T1wwBniNQ/6cC8ZT7XT6A=";
+    })
+    (fetchpatch {
+      name = "botan-3.14-deterministic-ecdsa-format.patch";
+      url = "https://codeberg.org/ChiPass/ChiPass/commit/387a12b979377cc42a708a3364f349021e06def2.patch";
+      hash = "sha256-5/2HrgO/wF9btdx9mkcCXtfGDQPmiXfCue5MtFMcSNc=";
+    })
   ];
 
   # Upstream develops against a build of PCSC from Xcode.
