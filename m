From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] gdbm: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:08 +0000
Message-ID: <447520.patch.6c8a73c60a64@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/6c8a73c60a643b8af28798c800037785a8490c56
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdbm/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdbm/package.nix b/pkgs/by-name/gd/gdbm/package.nix
index a31390c4ea3b..7604b22696d6 100644
--- a/pkgs/by-name/gd/gdbm/package.nix
+++ b/pkgs/by-name/gd/gdbm/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   testers,
   updateAutotoolsGnuConfigScriptsHook,
+  autoconf,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,12 +16,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-aiRQShTeSnRBA9y5Nr6Xbfb76IzP8mBl5UwcR5RvSl4=";
   };
 
-  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
+  nativeBuildInputs = [
+    updateAutotoolsGnuConfigScriptsHook
+  ]
+  # needed for testsuite.at patch below
+  ++ lib.optional stdenv.buildPlatform.isCygwin autoconf;
 
   hardeningDisable = [ "strictflexarrays3" ];
 
   configureFlags = [ (lib.enableFeature true "libgdbm-compat") ];
 
+  buildFlags = lib.optionalString stdenv.hostPlatform.isCygwin "LDFLAGS=-no-undefined";
+
   outputs = [
     "out"
     "dev"
@@ -42,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace tests/Makefile.in \
       --replace-fail '_LDADD = ../src/libgdbm.la ../compat/libgdbm_compat.la' \
                      '_LDADD = ../compat/libgdbm_compat.la ../src/libgdbm.la'
-    substituteInPlace tests/testsuite.at
+    substituteInPlace tests/testsuite.at \
       --replace-fail 'm4_include([dbmfetch03.at])' ""
   '';
 
