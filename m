From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice: import upstream patch in the hope to fix unpacking flakyness
Date: Thu, 17 Sep 2026 20:32:03 +0000
Message-ID: <564332.patch.e3b7b8bfc0af@nixpkgs.nixlore.dev>
In-Reply-To: <564332@nixpkgs.nixlore.dev>
References: <564332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564332/commits/e3b7b8bfc0afd065ae680b2a1825ede9e0cdca69
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libreoffice/26.8-add-dir-prereq.patch     | 43 +++++++++++++++++++
 .../office/libreoffice/default.nix            |  3 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/office/libreoffice/26.8-add-dir-prereq.patch

diff --git a/pkgs/applications/office/libreoffice/26.8-add-dir-prereq.patch b/pkgs/applications/office/libreoffice/26.8-add-dir-prereq.patch
new file mode 100644
index 000000000000..0bfc1726004e
--- /dev/null
+++ b/pkgs/applications/office/libreoffice/26.8-add-dir-prereq.patch
@@ -0,0 +1,43 @@
+From 747a5383ea0a7bbd413ba38754094493d9dbad57 Mon Sep 17 00:00:00 2001
+From: Andras Timar <andras.timar@collabora.com>
+Date: Thu, 23 Apr 2026 23:10:21 +0200
+Subject: [PATCH] gbuild: add .dir order-only prereq to UnpackedTarball version target
+
+Follow-up to b15dd2d51de5 "gbuild: rebuild UnpackedTarget when
+tarball changes". That commit made the new .version target the
+earliest thing in the unpack dep chain (UnpackedTarget.target ->
+UnpackedTarball.preparation -> UnpackedTarball.version), but forgot
+to give it the same order-only .dir prereq that .preparation and
+.target already have. On a from-scratch build (e.g. the Flatpak
+sandbox that starts with an empty workdir/) the .version recipe
+runs first, and `printf \$(UNPACKED_TARBALL) > \$@` fails with
+ENOENT because workdir/UnpackedTarball/ does not exist yet:
+
+  /bin/sh: line 1: .../workdir/UnpackedTarball/boost.version:
+    No such file or directory
+  make[1]: *** [solenv/gbuild/UnpackedTarball.mk:169:
+    .../workdir/UnpackedTarball/boost.version] Error 1
+
+Signed-off-by: Andras Timar <andras.timar@collabora.com>
+Change-Id: Ia6a16650711e9894e0e03a687f16adc204506be3
+Reviewed-on: https://gerrit.collaboraoffice.com/c/online/+/1474
+Tested-by: Jenkins CPCI <releng@collaboraoffice.com>
+Reviewed-by: Miklos Vajna <vmiklos@collabora.com>
+(cherry picked from commit 73bf8e51886b86878db3ceb99833f84ad326f483)
+Reviewed-on: https://gerrit.libreoffice.org/c/core/+/207067
+Reviewed-by: Julien Nabet <serval2412@yahoo.fr>
+Tested-by: Jenkins
+---
+
+diff --git a/solenv/gbuild/UnpackedTarball.mk b/solenv/gbuild/UnpackedTarball.mk
+index bce659b..cfdb7686 100644
+--- a/solenv/gbuild/UnpackedTarball.mk
++++ b/solenv/gbuild/UnpackedTarball.mk
+@@ -209,6 +209,7 @@
+ 
+ $(call gb_UnpackedTarball_get_preparation_target,$(1)) : $(gb_Module_CURRENTMAKEFILE) \
+ 	$(call gb_UnpackedTarball_get_version_target,$(1))
++$(call gb_UnpackedTarball_get_version_target,$(1)) :| $(dir $(call gb_UnpackedTarball_get_target,$(1))).dir
+ $(call gb_UnpackedTarball_get_preparation_target,$(1)) :| $(dir $(call gb_UnpackedTarball_get_target,$(1))).dir
+ $(call gb_UnpackedTarball_get_target,$(1)) :| $(dir $(call gb_UnpackedTarball_get_target,$(1))).dir
+ $(call gb_UnpackedTarball_get_final_target,$(1)) : $(call gb_UnpackedTarball_get_target,$(1))
diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index afb3b32da7ac..2c82feb8a489 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -429,6 +429,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
 
     ./fix-unpack-collabora.patch
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "26.8" && lib.versionOlder version "26.8.999") [
+    ./26.8-add-dir-prereq.patch
   ];
 
   postPatch = ''
