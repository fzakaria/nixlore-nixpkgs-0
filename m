From: "Noi0103" <noi0103@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] dhcpcd: add security patches
Date: Sun, 06 Dec 2026 04:44:18 +0000
Message-ID: <598203.patch.7277aec76dbe@nixpkgs.nixlore.dev>
In-Reply-To: <598203@nixpkgs.nixlore.dev>
References: <598203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598203/commits/7277aec76dbeebb5160bd9719c5cba5faa44b3ae
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These patches are included in the 10.5.0 release.

Not-cherry-picked-because: unstable accepted potentially breaking changes
---
 pkgs/by-name/dh/dhcpcd/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/by-name/dh/dhcpcd/package.nix b/pkgs/by-name/dh/dhcpcd/package.nix
index 713b0342bbfa..9cdfe3c5fa0d 100644
--- a/pkgs/by-name/dh/dhcpcd/package.nix
+++ b/pkgs/by-name/dh/dhcpcd/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   udev,
   freebsd,
@@ -36,6 +37,29 @@ stdenv.mkDerivation (finalAttrs: {
     freebsd.libcasper
   ];
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-56113.patch";
+      url = "https://github.com/NetworkConfiguration/dhcpcd/commit/5733d3c59a5651f64357ac11c98b4f39895c8d25.patch";
+      hash = "sha256-vDqx5t51SaZnfcumvG0DKMj0XfcGAtQHRyBBlSuBtEg=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-56114.patch";
+      url = "https://github.com/NetworkConfiguration/dhcpcd/commit/2f00c7bfc408b6582d331932dfa47829c4819029.patch";
+      hash = "sha256-3T6rvq2bD9GksO5dmSlILWd/3p6EmIrRAiX5UNPpX90=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-56116.patch";
+      url = "https://github.com/NetworkConfiguration/dhcpcd/commit/708b4a56bae080a5b18c2e0c4c6fbe103131a2b0.patch";
+      hash = "sha256-c9z1HWMBTFCelo6QXuNssG1ltps3GESuQXH1dW+BHXk=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-56117.patch";
+      url = "https://github.com/NetworkConfiguration/dhcpcd/commit/78ea09ed1633a583dbcde6e7bab9df4639ec8a34.patch";
+      hash = "sha256-BS6JhYZN6VL5xh27VlW8BnmlTiRyUmv4gM6L0uLoGBo=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace hooks/dhcpcd-run-hooks.in --replace /bin/sh ${runtimeShell}
   '';
