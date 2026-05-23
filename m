From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pony-corral: fix compile with 0.63+
Date: Sat, 23 May 2026 07:22:10 +0000
Message-ID: <523264.patch.2de3b61a68ee@nixpkgs.nixlore.dev>
In-Reply-To: <523264@nixpkgs.nixlore.dev>
References: <523264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523264/commits/2de3b61a68eeb9ada9398420c389d6c1b842eb44
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pony-corral/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/po/pony-corral/package.nix b/pkgs/by-name/po/pony-corral/package.nix
index 20693eae01a2..fa452718a743 100644
--- a/pkgs/by-name/po/pony-corral/package.nix
+++ b/pkgs/by-name/po/pony-corral/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   ponyc,
   nix-update-script,
 }:
@@ -17,6 +18,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-WblwyUm7mTdh3GvuSvO9bW6txbJeSS4qrvP4TeYk1uw=";
   };
 
+  patches = [
+    # Should be in the next release, fixes compile on newer versions
+    (fetchpatch {
+      url = "https://github.com/ponylang/corral/commit/10b85e36e5c7ec4503ecb80ff51aa2342e459805.patch";
+      hash = "sha256-wDvoW1t/F3ieNlwS+HtxVzhlFX4TDTbAnxJnJnsCvtc=";
+      includes = [ "corral/semver/version/compare_versions.pony" ];
+    })
+  ];
+
   env.arch =
     if stdenv.hostPlatform.isx86_64 then
       "x86-64"
