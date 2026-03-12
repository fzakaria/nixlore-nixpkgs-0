From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spandsp: disable `lpc10_tests` on ppc64
Date: Thu, 12 Mar 2026 04:47:40 +0000
Message-ID: <499147.patch.c4d7c303d311@nixpkgs.nixlore.dev>
In-Reply-To: <499147@nixpkgs.nixlore.dev>
References: <499147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499147/commits/c4d7c303d311fe6ec7615a43671ae718bac019aa
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LPC-10 test checks decoded audio against a reference WAV generated
on x86. On POWER, small float rounding differences in the encoder
accumulate over hundreds of frames and eventually produce different
output, even though the codec itself works correctly.
---
 pkgs/development/libraries/spandsp/common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/spandsp/common.nix b/pkgs/development/libraries/spandsp/common.nix
index c564d3da979e..8ceab5257191 100644
--- a/pkgs/development/libraries/spandsp/common.nix
+++ b/pkgs/development/libraries/spandsp/common.nix
@@ -176,6 +176,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Seemingly runs forever, with tons of output
     "v22bis_tests"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isPower64 [
+    # Output differs from x86-generated reference due to float precision
+    "lpc10_tests"
   ];
 
   checkPhase = ''
