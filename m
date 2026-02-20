From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgpg-error: Fix cross build for FreeBSD
Date: Fri, 20 Feb 2026 18:33:09 +0000
Message-ID: <492546.patch.95962cb05ba1@nixpkgs.nixlore.dev>
In-Reply-To: <492546@nixpkgs.nixlore.dev>
References: <492546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492546/commits/95962cb05ba1bd0314ad11f8913b5a541b0f6c37
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lock-obj-pub.x86_64-unknown-freebsd.h     | 21 +++++++++++++++++++
 pkgs/by-name/li/libgpg-error/package.nix      |  5 +++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/li/libgpg-error/lock-obj-pub.x86_64-unknown-freebsd.h

diff --git a/pkgs/by-name/li/libgpg-error/lock-obj-pub.x86_64-unknown-freebsd.h b/pkgs/by-name/li/libgpg-error/lock-obj-pub.x86_64-unknown-freebsd.h
new file mode 100644
index 000000000000..7341ae11910c
--- /dev/null
+++ b/pkgs/by-name/li/libgpg-error/lock-obj-pub.x86_64-unknown-freebsd.h
@@ -0,0 +1,21 @@
+## lock-obj-pub.x86_64-unknown-freebsd15.0.h
+## File created by gen-posix-lock-obj - DO NOT EDIT
+## To be included by mkheader into gpg-error.h
+
+typedef struct
+{
+  long _vers;
+  union {
+    volatile char _priv[8];
+    long _x_align;
+    long *_xp_align;
+  } u;
+} gpgrt_lock_t;
+
+#define GPGRT_LOCK_INITIALIZER {1,{{0,0,0,0,0,0,0,0}}}
+##
+## Local Variables:
+## mode: c
+## buffer-read-only: t
+## End:
+##
diff --git a/pkgs/by-name/li/libgpg-error/package.nix b/pkgs/by-name/li/libgpg-error/package.nix
index 22b6c6179c6f..5f02af2fa69c 100644
--- a/pkgs/by-name/li/libgpg-error/package.nix
+++ b/pkgs/by-name/li/libgpg-error/package.nix
@@ -34,6 +34,11 @@ stdenv.mkDerivation (
 
     postPatch = ''
       sed '/BUILD_TIMESTAMP=/s/=.*/=1970-01-01T00:01+0000/' -i ./configure
+    ''
+    # libgpg-error insists on having these generated files. They should be fairly ABI stable,
+    # so add one for FreeBSD.
+    + lib.optionalString (stdenv.hostPlatform.system == "x86_64-freebsd") ''
+      cp ${./lock-obj-pub.x86_64-unknown-freebsd.h} src/syscfg/lock-obj-pub.freebsd.h
     '';
 
     hardeningDisable = [ "strictflexarrays3" ];
