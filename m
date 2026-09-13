From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sngrep: fix CVE-2026-90558
Date: Sun, 13 Sep 2026 18:20:29 +0000
Message-ID: <562971.patch.49546c7a3212@nixpkgs.nixlore.dev>
In-Reply-To: <562971@nixpkgs.nixlore.dev>
References: <562971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562971/commits/49546c7a32121b6830750d597ecc39ba5b45c34f
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: NixOS/nixpkgs#562879
Stack Buffer Overflow via SIP Headers
---
 pkgs/by-name/sn/sngrep/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sn/sngrep/package.nix b/pkgs/by-name/sn/sngrep/package.nix
index 813fd9f93bc1..a047885fc73f 100644
--- a/pkgs/by-name/sn/sngrep/package.nix
+++ b/pkgs/by-name/sn/sngrep/package.nix
@@ -10,6 +10,7 @@
   openssl,
   pcre2,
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
 
