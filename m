From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] falcon: fix build with cmake4
Date: Mon, 05 Jan 2026 20:59:16 +0000
Message-ID: <477278.patch.55cb6608ba17@nixpkgs.nixlore.dev>
In-Reply-To: <477278@nixpkgs.nixlore.dev>
References: <477278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477278/commits/55cb6608ba176adf4390ad97d9f1ce77b40983fc
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 82d7f75791b95225882da6c33fe4cfffb6d4a639)
---
 pkgs/by-name/fa/falcon/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/fa/falcon/package.nix b/pkgs/by-name/fa/falcon/package.nix
index 156aff2f6507..f511b92ae385 100644
--- a/pkgs/by-name/fa/falcon/package.nix
+++ b/pkgs/by-name/fa/falcon/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   pcre,
@@ -20,6 +21,15 @@ stdenv.mkDerivation {
     hash = "sha256-0yLhwDVFNbfiW23hNxrvItCCkyaOvEbFSg1ZQuJvhIs=";
   };
 
+  patches = [
+    # part of https://github.com/falconpl/falcon/pull/11
+    (fetchpatch {
+      name = "bump-minimum-cmake-required-version.patch";
+      url = "https://github.com/falconpl/falcon/commit/a1f4fa1607249b0356c2cd2c54134cb3dc2dc231.patch";
+      hash = "sha256-oYLB+71/oan2MOyHTr/IpgDwik+T8ToP1q7AroaBq1g=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
