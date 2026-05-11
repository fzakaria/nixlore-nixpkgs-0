From: "Peter Collingbourne" <peter@pcc.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arm-trusted-firmware: add dtc to build dependencies
Date: Mon, 11 May 2026 09:18:24 +0000
Message-ID: <518985.patch.f70f148a741f@nixpkgs.nixlore.dev>
In-Reply-To: <518985@nixpkgs.nixlore.dev>
References: <518985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518985/commits/f70f148a741fcc404ea070c6f4c2676ea5c37460
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's needed by targets that use FDT_SOURCES.
---
 pkgs/misc/arm-trusted-firmware/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index 0ad2f8c3acb7..a4307b3e703e 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   openssl,
+  dtc,
   pkgsCross,
   buildPackages,
 
@@ -61,6 +62,7 @@ let
         nativeBuildInputs = [
           pkgsCross.arm-embedded.stdenv.cc # For Cortex-M0 firmware in RK3399
           openssl # For fiptool
+          dtc # Needed by targets that use FDT_SOURCES
         ];
 
         # Make the new toolchain guessing (from 2.14+) happy
