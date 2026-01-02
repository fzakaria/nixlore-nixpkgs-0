From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmixware: fix build with GCC 15
Date: Fri, 02 Jan 2026 00:43:23 +0000
Message-ID: <476087.patch.92306f13ebdd@nixpkgs.nixlore.dev>
In-Reply-To: <476087@nixpkgs.nixlore.dev>
References: <476087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476087/commits/92306f13ebdd53e1e17f23bb0f03a0f126c645f9
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmixware/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mm/mmixware/package.nix b/pkgs/by-name/mm/mmixware/package.nix
index b70467b2b5c1..488792b4f6dc 100644
--- a/pkgs/by-name/mm/mmixware/package.nix
+++ b/pkgs/by-name/mm/mmixware/package.nix
@@ -23,9 +23,13 @@ stdenv.mkDerivation {
     substituteInPlace Makefile --replace 'rm abstime.h' ""
   '';
 
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: mmix-config.o:(.bss+0x600): multiple definition of `buffer'; /build/ccDuGrwH.o:(.bss+0x20): first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
+  env.NIX_CFLAGS_COMPILE = toString [
+    # Workaround build failure on -fno-common toolchains:
+    #   ld: mmix-config.o:(.bss+0x600): multiple definition of `buffer'; /build/ccDuGrwH.o:(.bss+0x20): first defined here
+    "-fcommon"
+    # Workaround to build with GCC 15
+    "-std=gnu17"
+  ];
 
   nativeBuildInputs = [ tetex ];
   enableParallelBuilding = true;
