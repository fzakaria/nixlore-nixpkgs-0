From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rawtherapee: 5.12 -> 5.13
Date: Wed, 05 Aug 2026 17:39:48 +0000
Message-ID: <549607.patch.36f51b009eca@nixpkgs.nixlore.dev>
In-Reply-To: <549607@nixpkgs.nixlore.dev>
References: <549607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549607/commits/36f51b009eca6f693e14bb921286c271bf4ccf87
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/RawTherapee/RawTherapee/blob/5.13/RELEASE_NOTES.txt
Diff: https://github.com/RawTherapee/RawTherapee/compare/5.12...5.13
---
 pkgs/by-name/ra/rawtherapee/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ra/rawtherapee/package.nix b/pkgs/by-name/ra/rawtherapee/package.nix
index 00508760d363..5a683a54ad02 100644
--- a/pkgs/by-name/ra/rawtherapee/package.nix
+++ b/pkgs/by-name/ra/rawtherapee/package.nix
@@ -33,27 +33,21 @@
   exiv2,
   libraw,
   libjxl,
+  fmt,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rawtherapee";
-  version = "5.12";
+  version = "5.13";
 
   src = fetchurl {
     # The developers ask not to use the tarball from Github releases, see
     # https://www.rawtherapee.com/downloads/5.12/#news-relevant-to-package-maintainers
-    url = "https://rawtherapee.com/shared/source/rawtherapee-${finalAttrs.version}.tar.xz";
-    hash = "sha256-2abBBTfWSihbxGVnX+WaqpTOMiOCPfvs8K4slZkILVc=";
+    url = "https://github.com/RawTherapee/RawTherapee/releases/download/${finalAttrs.version}/rawtherapee-${finalAttrs.version}.tar.xz";
+    hash = "sha256-I73/SxgX4SdMEalLEdIcrFnpwbHSCXldMZRxDuc+d78=";
   };
 
   postPatch = ''
-    # https://github.com/NixOS/nixpkgs/issues/475835
-    # https://github.com/RawTherapee/RawTherapee/issues/7443#issuecomment-3014132156
-    # remove for 5.13
-    substituteInPlace rtengine/procparams.cc --replace \
-      'outputProfile(options.rtSettings.srgb),' \
-      'outputProfile("RTv4_sRGB"),'
-
     cat <<EOF > ReleaseInfo.cmake
     set(GIT_DESCRIBE ${finalAttrs.version})
     set(GIT_BRANCH ${finalAttrs.version})
@@ -102,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     exiv2
     libraw
     libjxl
+    fmt
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libcanberra-gtk3
@@ -114,6 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DPROC_TARGET_NUMBER=2"
     "-DCACHE_NAME_SUFFIX=\"\""
     "-DWITH_SYSTEM_LIBRAW=\"ON\""
+    "-DWITH_SYSTEM_FMT=\"ON\""
     "-DWITH_JXL=\"ON\""
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
