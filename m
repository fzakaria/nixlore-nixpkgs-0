From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aribb24: make use of autoreconfHook
Date: Mon, 15 Sep 2025 15:14:22 +0000
Message-ID: <443184.patch.2e112cc714a0@nixpkgs.nixlore.dev>
In-Reply-To: <443184@nixpkgs.nixlore.dev>
References: <443184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443184/commits/2e112cc714a0cc0b5031df11a670adbd7df22129
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/aribb24/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ar/aribb24/package.nix b/pkgs/by-name/ar/aribb24/package.nix
index a9c35c8bed88..807d706c9dbb 100644
--- a/pkgs/by-name/ar/aribb24/package.nix
+++ b/pkgs/by-name/ar/aribb24/package.nix
@@ -4,9 +4,7 @@
   fetchFromGitLab,
   testers,
   gitUpdater,
-  autoconf,
-  automake,
-  libtool,
+  autoreconfHook,
   pkg-config,
   libpng,
 }:
@@ -28,14 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    autoconf
-    automake
-    libtool
+    autoreconfHook
     pkg-config
   ];
 
-  preConfigure = "autoreconf --install";
-
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
