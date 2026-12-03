From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildMozillaMach: fix ESR 140 again
Date: Thu, 03 Dec 2026 13:04:34 +0000
Message-ID: <597052.patch.9809b00fb72a@nixpkgs.nixlore.dev>
In-Reply-To: <597052@nixpkgs.nixlore.dev>
References: <597052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597052/commits/9809b00fb72a8c2bbe6fc046d3cda60d9afde03a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs older NSS, apparently, regressed in 7b6a31f7924e62a76444c
https://hydra.nixos.org/build/355638739/step/1/log/tail

Not-cherry-picked-because: we don't support ESR 140 in newer nixpkgs branches
---
 pkgs/build-support/build-mozilla-mach/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 86f8e80ecc9d..607a0de68217 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -92,6 +92,7 @@ in
   libwebp,
   nasm,
   nspr,
+  nss_esr,
   nss_esr_3_125,
   nss_latest,
   onnxruntime,
@@ -615,7 +616,14 @@ buildStdenv.mkDerivation {
       pixman
       xorgproto
       zlib
-      (if (lib.versionAtLeast version "154") then nss_latest else nss_esr_3_125)
+      (
+        if (lib.versionAtLeast version "154") then
+          nss_latest
+        else if (lib.versionAtLeast version "144") then
+          nss_esr_3_125
+        else
+          nss_esr
+      )
     ]
     ++ lib.optional alsaSupport alsa-lib
     ++ lib.optional jackSupport libjack2
