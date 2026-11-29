From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lame: Enable nasmSupport only when targeting x86 arch
Date: Sun, 29 Nov 2026 20:10:16 +0000
Message-ID: <595201.patch.129dbf4e361e@nixpkgs.nixlore.dev>
In-Reply-To: <595201@nixpkgs.nixlore.dev>
References: <595201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595201/commits/129dbf4e361ec505c63253fdbfbcbc91958e1b77
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NASM is an x86-targeting assembler. diffoscopeMinimal on aarch64-linux found no real difference in the build results between it
being enabled vs disabled.
---
 pkgs/by-name/la/lame/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lame/package.nix b/pkgs/by-name/la/lame/package.nix
index f12b4efe279e..84a6cecf9080 100644
--- a/pkgs/by-name/la/lame/package.nix
+++ b/pkgs/by-name/la/lame/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   testers,
-  nasmSupport ? true,
+  nasmSupport ? stdenv.hostPlatform.isx86,
   nasm, # Assembly optimizations
   cpmlSupport ? true, # Compaq's fast math library
   #, efenceSupport ? false, libefence # Use ElectricFence for malloc debugging
