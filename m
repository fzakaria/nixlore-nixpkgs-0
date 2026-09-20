From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sipp: fix CVE-2026-90780 CVE-2026-90779 CVE-2026-90778
Date: Sun, 20 Sep 2026 09:18:11 +0000
Message-ID: <565177.patch.5f1b24a4dc4d@nixpkgs.nixlore.dev>
In-Reply-To: <565177@nixpkgs.nixlore.dev>
References: <565177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565177/commits/5f1b24a4dc4d95ae8d0f7ac41eecb5617cfde7be
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: NixOS/nixpkgs#563484 NixOS/nixpkgs#563488 NixOS/nixpkgs#563490
(cherry picked from commit 9de4576453e7c18e2095a41d2a3250ba5ca4810b)
---
 pkgs/by-name/si/sipp/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/si/sipp/package.nix b/pkgs/by-name/si/sipp/package.nix
index 74930f27f569..77883e9d3b87 100644
--- a/pkgs/by-name/si/sipp/package.nix
+++ b/pkgs/by-name/si/sipp/package.nix
@@ -7,6 +7,7 @@
   cmake,
   openssl,
   lksctp-tools,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,6 +21,25 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1JKKD3rEddCzXrbNpbzvhFXlTlkTXlP7vmRXvlGzkgI=";
   };
 
+  # TODO: Remove this patches once SIPP releases a version newer than 3.7.7.
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-90780.patch";
+      url = "https://github.com/SIPp/sipp/commit/8ddfb43359703e665041a955543e07f504f80232.patch";
+      hash = "sha256-MYzy6C5yOwEJ7lo+GDdfTRlJ1t4ABtnm7ha+gAwoARo=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-90779.patch";
+      url = "https://github.com/SIPp/sipp/commit/09916a92de768ab08056a78e4731f9edc3853e1c.patch";
+      hash = "sha256-MJe6SMT3yNzbep9/eC4ELCqxMKwe/v9ZkB4q/R0dpUg=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-90778.patch";
+      url = "https://github.com/SIPp/sipp/commit/d913c75c4ac55fe6d2b79c6dc23d8aa36dbc5283.patch";
+      hash = "sha256-SEufhy4qB8PTWVwr5TE783P0yWjZk2/jcBGlqtJIbXc=";
+    })
+  ];
+
   postPatch = ''
     echo '#define SIPP_VERSION VERSION' > include/version.h
     echo '#define VERSION "v${finalAttrs.version}"' >> include/version.h
