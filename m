From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] qcsxcad: fix for CMake v4
Date: Mon, 20 Oct 2025 19:03:17 +0000
Message-ID: <453953.patch.4ce01653382c@nixpkgs.nixlore.dev>
In-Reply-To: <453953@nixpkgs.nixlore.dev>
References: <453953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453953/commits/4ce01653382c437497104d38c6f525a8c9dfdfff
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qc/qcsxcad/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/qc/qcsxcad/package.nix b/pkgs/by-name/qc/qcsxcad/package.nix
index 8d8b0fc4dfcc..00035bb2c64a 100644
--- a/pkgs/by-name/qc/qcsxcad/package.nix
+++ b/pkgs/by-name/qc/qcsxcad/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   csxcad,
   tinyxml,
@@ -20,6 +21,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bX6e3ugHJynU9tP70BV8TadnoGg1VO7SAYJueMkMAyo=";
   };
 
+  patches = [
+    # ref. https://github.com/thliebig/QCSXCAD/pull/18 merged upstream
+    (fetchpatch {
+      name = "fix-cmake-40-issues.patch";
+      url = "https://github.com/thliebig/QCSXCAD/commit/200c9c211ee1401d6dce2bcbf2543089cdc67208.patch";
+      hash = "sha256-OVihvjBRTQ87l0bBq2J8aWC7WdFCPqy5CtU4S5a11Xw=";
+    })
+    (fetchpatch {
+      name = "update-cmake-minimum-required.patch";
+      url = "https://github.com/thliebig/QCSXCAD/commit/64a4bdc13511690499756e6602076c1e70cf4ee7.patch";
+      hash = "sha256-rzVj9YdAJVxhTatTO5MxZJInb1RB0qqmPFAkI2nxpQ0=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
