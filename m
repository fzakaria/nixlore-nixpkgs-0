From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sngrep: fix CVE-2026-90558
Date: Sun, 13 Sep 2026 21:06:15 +0000
Message-ID: <563008.patch.002348c6db00@nixpkgs.nixlore.dev>
In-Reply-To: <563008@nixpkgs.nixlore.dev>
References: <563008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563008/commits/002348c6db00b85dceed6062c87bf2c1b6a9ee6e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: NixOS/nixpkgs#562879
Stack Buffer Overflow via SIP Headers

(cherry picked from commit 49546c7a32121b6830750d597ecc39ba5b45c34f)
---
 pkgs/by-name/sn/sngrep/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sn/sngrep/package.nix b/pkgs/by-name/sn/sngrep/package.nix
index a0033a48bfa5..9340de75ff7e 100644
--- a/pkgs/by-name/sn/sngrep/package.nix
+++ b/pkgs/by-name/sn/sngrep/package.nix
@@ -10,6 +10,7 @@
   openssl,
   pcre,
   pkg-config,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -46,6 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
+    # TODO: Remove this patch when updating to version 1.8.5
+    (fetchpatch {
+      name = "CVE-2026-90558.patch";
+      url = "https://github.com/irontec/sngrep/commit/1ff74ee3ab5ff280e8ba976aa8c744dca57eb35b.patch";
+      hash = "sha256-QizEvKztbosj3GoRtG9yxeqTglyBNLuuOmPF92XU7BE=";
+    })
+
     ./fix-sng_strncpy-declaration.patch
   ];
 
