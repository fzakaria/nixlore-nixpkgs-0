From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lockfile-progs: 0.1.19 -> 0.2.0
Date: Wed, 13 May 2026 17:23:56 +0000
Message-ID: <519858.patch.e1e079ad0bfb@nixpkgs.nixlore.dev>
In-Reply-To: <519858@nixpkgs.nixlore.dev>
References: <519858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519858/commits/e1e079ad0bfbf2dcf8759d04eab37e4c3d4ae72e
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lockfile-progs/package.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/lo/lockfile-progs/package.nix b/pkgs/by-name/lo/lockfile-progs/package.nix
index 2cdf16824d98..f780d8cf77e7 100644
--- a/pkgs/by-name/lo/lockfile-progs/package.nix
+++ b/pkgs/by-name/lo/lockfile-progs/package.nix
@@ -7,19 +7,27 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lockfile-progs";
-  version = "0.1.19";
+  version = "0.2.0";
 
   src = fetchurl {
-    url = "mirror://debian/pool/main/l/lockfile-progs/lockfile-progs_${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-LFcEsByPR0+CkheA5Fkqknsr9qbXYWNUpsXXzVZkhX4=";
+    url = "mirror://debian/pool/main/l/lockfile-progs/lockfile-progs_${finalAttrs.version}.tar.xz";
+    sha256 = "sha256-KYj7WotAflLiqmKCzkVJf0Zckh1ZETjBAPSJghWETJA=";
   };
 
   buildInputs = [ liblockfile ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU (toString [
-    # Needed with GCC 12
-    "-Wno-error=format-overflow"
-  ]);
+  preBuild = ''
+    patchShebangs .
+  '';
+
+  env.NIX_CFLAGS_COMPILE =
+    lib.optionalString stdenv.cc.isGNU (toString [
+      # Needed with GCC 12
+      "-Wno-error=format-overflow"
+    ])
+    + lib.optionalString stdenv.hostPlatform.isDarwin (toString [
+      "-Wno-error=c23-extensions"
+    ]);
 
   installPhase = ''
     runHook preInstall
