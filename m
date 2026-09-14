From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] lix: drop curl workaround
Date: Mon, 14 Sep 2026 05:07:49 +0000
Message-ID: <563094.patch.e93c6d62045f@nixpkgs.nixlore.dev>
In-Reply-To: <563094@nixpkgs.nixlore.dev>
References: <563094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563094/commits/e93c6d62045f2d734cb763170fdeb3a651f1e879
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix landed in 8.22.0

(cherry picked from commit 25a4b5ebfb0aff34dd787bc424ef14fff17ff5d7)
---
 .../package-management/lix/common-lix.nix     | 25 ++-----------------
 1 file changed, 2 insertions(+), 23 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index fdd550e8c8d1..b329a8e5dc93 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -127,27 +127,6 @@ let
       ''
         substitute $inputPath $out --replace-fail @deps@ "$(cat ${deps})"
       '';
-
-  # curl 8.21.0 /somehow/ breaks Lix unit tests.
-  # See https://github.com/NixOS/nixpkgs/issues/534713
-  # FIXME remove once fixed
-  curl-fixed = curl.overrideAttrs (
-    {
-      patches ? [ ],
-      ...
-    }:
-    {
-      patches = patches ++ [
-        # See https://github.com/curl/curl/commit/2a2104f3cff44bb28bb570a093be52bbeeed8f23
-        (fetchpatch2 {
-          name = "fix-wakeup-consumption-revert.patch";
-          url = "https://github.com/curl/curl/commit/2a2104f3cff44bb28bb570a093be52bbeeed8f23.patch";
-          hash = "sha256-dkwr1ZaR7XB408JxeIKhuHxJrlwf3J01jL6lnOLXo1I=";
-          revert = true;
-        })
-      ];
-    }
-  );
 in
 # gcc miscompiles coroutines at least until 13.2, possibly longer
 # do not remove this check unless you are sure you (or your users) will not report bugs to Lix upstream about GCC miscompilations.
@@ -265,14 +244,14 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ util-linuxMinimal ]
   ++ lib.optionals (lib.versionAtLeast version "2.94") [ zstd ]
   ++ lib.optionals (withPlugins && finalAttrs.doInstallCheck) [
-    curl-fixed
+    curl
   ];
 
   buildInputs = [
     boost
     brotli
     bzip2
-    curl-fixed
+    curl
     capnproto
     editline
     openssl
