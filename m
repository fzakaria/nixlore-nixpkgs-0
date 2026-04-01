From: "Sascha Grunert" <sgrunert@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlib: fix s390x vectorized CRC32 build
Date: Wed, 01 Apr 2026 08:17:54 +0000
Message-ID: <505640.patch.dcb1e1215068@nixpkgs.nixlore.dev>
In-Reply-To: <505640@nixpkgs.nixlore.dev>
References: <505640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505640/commits/dcb1e1215068a1db593897e69480ad0acfa0cd54
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sascha Grunert <sgrunert@redhat.com>
---
 pkgs/development/libraries/zlib/default.nix   |  4 ++++
 .../libraries/zlib/fix-s390x-vgfmaflag.patch  | 20 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/libraries/zlib/fix-s390x-vgfmaflag.patch

diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 769a6283e438..c920e89d79f4 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -46,6 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-uzKaCizQJ00FUZ1hxmfAYuBpkNcuEl7i36jeZPARnRY=";
     };
 
+  # https://github.com/madler/zlib/commit/60ab906ea29f4f67204c4398be4ec5af8d7e87c7
+  # Fix s390x vectorized CRC32 build by passing VGFMAFLAG through configure.
+  patches = lib.optional stdenv.hostPlatform.isS390 ./fix-s390x-vgfmaflag.patch;
+
   postPatch = ''
     substituteInPlace configure \
       --replace-fail '/usr/bin/libtool' '${stdenv.cc.targetPrefix}ar' \
diff --git a/pkgs/development/libraries/zlib/fix-s390x-vgfmaflag.patch b/pkgs/development/libraries/zlib/fix-s390x-vgfmaflag.patch
new file mode 100644
index 000000000000..4b09ad641a21
--- /dev/null
+++ b/pkgs/development/libraries/zlib/fix-s390x-vgfmaflag.patch
@@ -0,0 +1,20 @@
+diff --git a/configure b/configure
+index bc723443e..4e6c8d85b 100755
+--- a/configure
++++ b/configure
+@@ -1024,6 +1024,7 @@ sed < ${SRCDIR}Makefile.in "
+ /^LDFLAGS *=/s#=.*#=$LDFLAGS#
+ /^LDSHARED *=/s#=.*#=$LDSHARED#
+ /^CPP *=/s#=.*#=$CPP#
++/^VGFMAFLAG *=/s#=.*#=$VGFMAFLAG#
+ /^STATICLIB *=/s#=.*#=$STATICLIB#
+ /^SHAREDLIB *=/s#=.*#=$SHAREDLIB#
+ /^SHAREDLIBV *=/s#=.*#=$SHAREDLIBV#
+@@ -1054,6 +1055,7 @@ sed < ${SRCDIR}zlib.pc.in "
+ /^CC *=/s#=.*#=$CC#
+ /^CFLAGS *=/s#=.*#=$CFLAGS#
+ /^CPP *=/s#=.*#=$CPP#
++/^VGFMAFLAG *=/s#=.*#=$VGFMAFLAG#
+ /^LDSHARED *=/s#=.*#=$LDSHARED#
+ /^STATICLIB *=/s#=.*#=$STATICLIB#
+ /^SHAREDLIB *=/s#=.*#=$SHAREDLIB#
