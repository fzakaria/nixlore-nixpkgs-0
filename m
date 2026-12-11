From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/freebsd: update gnu-config scripts of autotools packages
Date: Fri, 11 Dec 2026 05:01:25 +0000
Message-ID: <600626.patch.c729ec346184@nixpkgs.nixlore.dev>
In-Reply-To: <600626@nixpkgs.nixlore.dev>
References: <600626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600626/commits/c729ec346184c8b5c89f36a4f702f99dd99af562
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/freebsd/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 0192238b7ae8..89fc7f01da3f 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -412,7 +412,14 @@ let
         extraNativeBuildInputs = [
           ./unpack-source.sh
           ./always-patchelf.sh
-        ];
+        ]
+        # Many tarballs come with obsolete config.guess and config.sub scripts,
+        # which run programs missing from the build sandbox, such as
+        # /usr/bin/uname.  The first stage goes without, as its previous stage
+        # holds only the bootstrap tools.
+        ++ lib.optional (
+          prevStage ? updateAutotoolsGnuConfigScriptsHook
+        ) prevStage.updateAutotoolsGnuConfigScriptsHook;
         cc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
           inherit lib stdenvNoCC;
           name = "${name}-cc";
@@ -561,6 +568,11 @@ in
         ninja
         ;
       fetchurlReal = super.fetchurl;
+      # The final stdenv copies these scripts into source trees, and some
+      # packages, such as automake and libtool, install them with their
+      # #! line as it is.  Keep it #! /bin/sh, as in the bootstrap stages of
+      # the GNU/Linux and Darwin stdenvs, rather than the bootstrap shell.
+      gnu-config = super.gnu-config.overrideAttrs { dontPatchShebangs = true; };
       freebsd = super.freebsd.overrideScope (
         self': super': {
           locales = prevStage.freebsd.locales;
