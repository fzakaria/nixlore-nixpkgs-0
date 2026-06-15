From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] giflib: suppress missing symbol error on Darwin
Date: Mon, 15 Jun 2026 13:27:06 +0000
Message-ID: <531959.patch.1363f8e04535@nixpkgs.nixlore.dev>
In-Reply-To: <531959@nixpkgs.nixlore.dev>
References: <531959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531959/commits/1363f8e04535d27233fc0e54a76366733fcbd733
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

giflib fails to build due to a missing symbol in libutil.dylib. The
included patch is based on the discussion in the upstream bug.
---
 ...ess-undefined-symbol-error-on-Darwin.patch | 25 +++++++++++++++++++
 pkgs/by-name/gi/giflib/package.nix            |  3 +++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/gi/giflib/0001-Suppress-undefined-symbol-error-on-Darwin.patch

diff --git a/pkgs/by-name/gi/giflib/0001-Suppress-undefined-symbol-error-on-Darwin.patch b/pkgs/by-name/gi/giflib/0001-Suppress-undefined-symbol-error-on-Darwin.patch
new file mode 100644
index 000000000000..461f4d06512a
--- /dev/null
+++ b/pkgs/by-name/gi/giflib/0001-Suppress-undefined-symbol-error-on-Darwin.patch
@@ -0,0 +1,25 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sun, 14 Jun 2026 10:49:22 -0400
+Subject: [PATCH] Suppress undefined symbol error on Darwin
+
+---
+ Makefile | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Makefile b/Makefile
+index f347162..720bffa 100644
+--- a/Makefile
++++ b/Makefile
+@@ -133,7 +133,7 @@ libgif.a: $(OBJECTS) $(HEADERS)
+ 
+ $(LIBUTILSO): $(UOBJECTS) $(UHEADERS)
+ ifeq ($(UNAME), Darwin)
+-	$(CC) $(CFLAGS) -dynamiclib -current_version $(LIBVER) $(UOBJECTS) -o $(LIBUTILSO)
++	$(CC) $(CFLAGS) -dynamiclib -current_version $(LIBVER) $(UOBJECTS) -Wl,-U,_GifErrorString -o $(LIBUTILSO)
+ else
+ 	$(CC) $(CFLAGS) $(CPPLAGS) -shared $(LDFLAGS) -Wl,-soname -Wl,$(LIBUTILSOMAJOR) -o $(LIBUTILSO) $(UOBJECTS)
+ endif
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/gi/giflib/package.nix b/pkgs/by-name/gi/giflib/package.nix
index b2142aa2869f..1fa7deb61a00 100644
--- a/pkgs/by-name/gi/giflib/package.nix
+++ b/pkgs/by-name/gi/giflib/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # Fix missing symbol error on Darwin when linking libutil.dylib.
+    # Based on discussion in https://sourceforge.net/p/giflib/bugs/189/.
+    ./0001-Suppress-undefined-symbol-error-on-Darwin.patch
   ]
   ++ lib.optionals stdenv.hostPlatform.isMinGW [
     # Build dll libraries.
