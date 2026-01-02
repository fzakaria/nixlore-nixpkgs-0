From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quick-lint-js: fix build after GCC 15
Date: Fri, 02 Jan 2026 21:33:00 +0000
Message-ID: <476377.patch.b7dbcb5d2701@nixpkgs.nixlore.dev>
In-Reply-To: <476377@nixpkgs.nixlore.dev>
References: <476377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476377/commits/b7dbcb5d27014be118e433bfc11ac825774cc5f6
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quick-lint-js/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/qu/quick-lint-js/package.nix b/pkgs/by-name/qu/quick-lint-js/package.nix
index bbdcb9dfeae9..8dbf16b71b7e 100644
--- a/pkgs/by-name/qu/quick-lint-js/package.nix
+++ b/pkgs/by-name/qu/quick-lint-js/package.nix
@@ -2,10 +2,12 @@
   buildPackages,
   cmake,
   fetchFromGitHub,
+  fetchpatch2,
   lib,
   ninja,
   stdenv,
   versionCheckHook,
+
 }:
 
 let
@@ -53,6 +55,13 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "quick-lint-js";
   inherit version src;
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/quick-lint/quick-lint-js/commit/a2798b35021f34bc798e2b70ec703075dd5eb7f6.patch";
+      hash = "sha256-jEzFFntk94HQPNYLqU1XlwCnhaqt95Kk3TXmfqBGxBc=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
