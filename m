From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] gettext.setupHook: Do not add -lintl to NIX_LDFLAGS
Date: Sun, 27 Sep 2026 13:11:14 +0000
Message-ID: <567488.patch.b662516cd418@nixpkgs.nixlore.dev>
In-Reply-To: <567488@nixpkgs.nixlore.dev>
References: <567488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567488/commits/b662516cd4183a7dbe7deecc693e358d25f3ae38
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstreams should be responsible for declaring the libraries they need.

This was introduced in https://github.com/NixOS/nixpkgs/pull/37012.
---
 pkgs/development/libraries/gettext/default.nix           | 5 +----
 pkgs/development/libraries/gettext/gettext-setup-hook.sh | 8 --------
 2 files changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index aa242f4e262a..b06488d03077 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -91,10 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     ../../../build-support/setup-hooks/role.bash
     ./gettext-setup-hook.sh
   ];
-  env = {
-    gettextNeedsLdflags = stdenv.hostPlatform.libc != "glibc" && !stdenv.hostPlatform.isMusl;
-  }
-  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     # macOS iconv implementation is slightly broken since Sonoma
     # https://github.com/Homebrew/homebrew-core/pull/199639
     # https://savannah.gnu.org/bugs/index.php?66541
diff --git a/pkgs/development/libraries/gettext/gettext-setup-hook.sh b/pkgs/development/libraries/gettext/gettext-setup-hook.sh
index 5cc9655a89bc..70a4722b2ca5 100644
--- a/pkgs/development/libraries/gettext/gettext-setup-hook.sh
+++ b/pkgs/development/libraries/gettext/gettext-setup-hook.sh
@@ -7,11 +7,3 @@ gettextDataDirsHook() {
 }
 
 addEnvHooks "$hostOffset" gettextDataDirsHook
-
-# libintl must be listed in load flags on non-Glibc
-# it doesn't hurt to have it in Glibc either though
-if [ -n "@gettextNeedsLdflags@" -a -z "${dontAddExtraLibs-}" ]; then
-    # See pkgs/build-support/setup-hooks/role.bash
-    getHostRole
-    export NIX_LDFLAGS${role_post}+=" -lintl"
-fi
