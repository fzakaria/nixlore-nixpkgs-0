From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatcc: fix CVE-2026-116734
Date: Sun, 29 Nov 2026 16:58:57 +0000
Message-ID: <595122.patch.849e18e606ad@nixpkgs.nixlore.dev>
In-Reply-To: <595122@nixpkgs.nixlore.dev>
References: <595122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595122/commits/849e18e606adf55da74cf8c99636a92ea3581aa8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The verifier's overflow guard in check_header was guarded by a condition
that is always true, making the check dead code. On 32-bit builds a
crafted buffer offset could wrap the bounds check and cause an
out-of-bounds read.

Apply the upstream fix.

(cherry picked from commit 400cd713d32bcff996c53d189df0ad5c96f7e7e0)
---
 pkgs/by-name/fl/flatcc/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/fl/flatcc/package.nix b/pkgs/by-name/fl/flatcc/package.nix
index 7538a293e0d4..01d5199ecba5 100644
--- a/pkgs/by-name/fl/flatcc/package.nix
+++ b/pkgs/by-name/fl/flatcc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   versionCheckHook,
   nix-update-script,
@@ -23,6 +24,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  # CVE-2026-116734: the overflow guard in check_header was dead code.
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-116734.patch";
+      url = "https://github.com/dvidelabs/flatcc/commit/0df9c097a19badc8bd22d93af8fd47bd291e5d9f.patch";
+      excludes = [ "CHANGELOG.md" ];
+      hash = "sha256-xSKzWtcgmIl91IQ78Q8diIYAzvxrh3/AhELC5hgjxHA=";
+    })
+  ];
+
   cmakeFlags = [
     (lib.cmakeBool "FLATCC_INSTALL" true)
   ];
