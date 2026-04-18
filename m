From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libiconvReal: add UTF-8-MAC encoding patch
Date: Sat, 18 Apr 2026 03:32:18 +0000
Message-ID: <511070.patch.3c368dcff7ee@nixpkgs.nixlore.dev>
In-Reply-To: <511070@nixpkgs.nixlore.dev>
References: <511070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511070/commits/3c368dcff7ee95bc70a95b1e12bd02f0bdc29c95
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libiconv/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
index 294e7a81d5e4..966b3840f0c9 100644
--- a/pkgs/development/libraries/libiconv/default.nix
+++ b/pkgs/development/libraries/libiconv/default.nix
@@ -31,8 +31,18 @@ stdenv.mkDerivation rec {
   setupHooks = [
     ../../../build-support/setup-hooks/role.bash
     ./setup-hook.sh
+  patches = [
+    # Add support for the UTF-8-MAC encoding. This is needed for correct behavior of applications that interact with
+    # the filesystem on Darwin because it uses a variant of NFD to store filenames.
+    (fetchurl {
+      url = "https://raw.githubusercontent.com/macports/macports-ports/ce1083dbec406fcea0f2678308ae85639798aa6e/textproc/libiconv/files/patch-utf8mac.diff";
+      hash = "sha256-aqoTDIunKnWLHPizdWbU6eCDZXaj2s+GJwtg6Spzfio=";
+    })
   ];
 
+  # The patch for UTF-8-MAC requires -p0. It can’t use `fetchpatch2` because that results in an infinite recursion.
+  patchFlags = [ "-p0" ];
+
   postPatch =
     lib.optionalString
       (
@@ -82,6 +92,12 @@ stdenv.mkDerivation rec {
   # remove after gnulib is updated
   ++ lib.optional stdenv.hostPlatform.isCygwin "gl_cv_clean_version_stddef=yes";
 
+  preBuild = ''
+    # The UTF-8-MAC patch requires regenerating `flags.h`
+    make -C lib genflags
+    lib/genflags > lib/flags.h
+  '';
+
   passthru = { inherit setupHooks; };
 
   meta = {
