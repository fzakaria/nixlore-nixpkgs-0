From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] buildMozillaMach: use nss_esr_3_125 for 153
Date: Tue, 24 Nov 2026 09:32:19 +0000
Message-ID: <592506.patch.7b6a31f7924e@nixpkgs.nixlore.dev>
In-Reply-To: <592506@nixpkgs.nixlore.dev>
References: <592506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592506/commits/7b6a31f7924e62a76444cc8da6e62341b0e1f91a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 51e55bd4fde2419999474edd03b6f5af25eb85d0)
---
 pkgs/build-support/build-mozilla-mach/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index e2dafe02755d..86f8e80ecc9d 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -92,7 +92,7 @@ in
   libwebp,
   nasm,
   nspr,
-  nss_esr,
+  nss_esr_3_125,
   nss_latest,
   onnxruntime,
   pango,
@@ -615,7 +615,7 @@ buildStdenv.mkDerivation {
       pixman
       xorgproto
       zlib
-      (if (lib.versionAtLeast version "144") then nss_latest else nss_esr)
+      (if (lib.versionAtLeast version "154") then nss_latest else nss_esr_3_125)
     ]
     ++ lib.optional alsaSupport alsa-lib
     ++ lib.optional jackSupport libjack2
