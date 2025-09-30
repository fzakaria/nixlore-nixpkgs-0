From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] nix: fix builder PATH on cygwin
Date: Tue, 30 Sep 2025 16:23:53 +0000
Message-ID: <447520.patch.bb3ef66743c9@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/bb3ef66743c9188b8901115bceae5bec54de240c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...nclude-bin-in-builder-PATH-on-cygwin.patch | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/tools/package-management/nix/patches/Include-bin-in-builder-PATH-on-cygwin.patch

diff --git a/pkgs/tools/package-management/nix/patches/Include-bin-in-builder-PATH-on-cygwin.patch b/pkgs/tools/package-management/nix/patches/Include-bin-in-builder-PATH-on-cygwin.patch
new file mode 100644
index 000000000000..1b54a1f555ec
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/Include-bin-in-builder-PATH-on-cygwin.patch
@@ -0,0 +1,32 @@
+From b64bfd3db32542324cc724fc8b2a6e36bf856f47 Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Wed, 1 Oct 2025 13:36:33 -0300
+Subject: [PATCH] Include /bin in builder PATH on cygwin
+
+---
+ src/libstore/unix/build/derivation-builder.cc | 9 ++++++++-
+ 1 file changed, 8 insertions(+), 1 deletion(-)
+
+diff --git a/src/libstore/unix/build/derivation-builder.cc b/src/libstore/unix/build/derivation-builder.cc
+index f94bb40cc..d817f954d 100644
+--- a/src/libstore/unix/build/derivation-builder.cc
++++ b/src/libstore/unix/build/derivation-builder.cc
+@@ -981,7 +981,14 @@ void DerivationBuilderImpl::initEnv()
+     /* Most shells initialise PATH to some default (/bin:/usr/bin:...) when
+        PATH is not set.  We don't want this, so we fill it in with some dummy
+        value. */
+-    env["PATH"] = "/path-not-set";
++    env["PATH"] =
++#ifdef __CYGWIN__
++        // on cygwin we always need /bin in PATH, so cygwin1.dll can be found
++        "/bin"
++#else
++        "/path-not-set"
++#endif
++        ;
+ 
+     /* Set HOME to a non-existing path to prevent certain programs from using
+        /etc/passwd (or NIS, or whatever) to locate the home directory (for
+-- 
+2.51.0
+
