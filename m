From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] w3m: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:25 +0000
Message-ID: <447520.patch.fd08fab69740@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/fd08fab697400b9a7cbdea751f952871222ad9ab
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/w3/w3m/fix-cygwin-build.patch | 34 ++++++++++++++++++++++
 pkgs/by-name/w3/w3m/package.nix            |  9 +++++-
 2 files changed, 42 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/w3/w3m/fix-cygwin-build.patch

diff --git a/pkgs/by-name/w3/w3m/fix-cygwin-build.patch b/pkgs/by-name/w3/w3m/fix-cygwin-build.patch
new file mode 100644
index 000000000000..39aa7d6d0fdd
--- /dev/null
+++ b/pkgs/by-name/w3/w3m/fix-cygwin-build.patch
@@ -0,0 +1,34 @@
+diff --git a/config.h.in b/config.h.in
+index 623b5f9..26376fe 100644
+--- a/config.h.in
++++ b/config.h.in
+@@ -198,7 +198,6 @@
+ 
+ #if defined( __CYGWIN__ )
+ #define SUPPORT_NETBIOS_SHARE 1
+-#define SUPPORT_WIN9X_CONSOLE_MBCS 1
+ #endif
+ 
+ #if defined(__CYGWIN__) && defined(__x86_64__)
+diff --git a/terms.c b/terms.c
+index c77b87a..56b9306 100644
+--- a/terms.c
++++ b/terms.c
+@@ -2112,17 +2112,6 @@ term_title(const char *s)
+  * TERM=cygwin special handle announced deprecation and
+  * no one complains
+  */
+-#ifdef __CYGWIN__
+-	if (isLocalConsole && title_str == CYGWIN_TITLE) {
+-	    Str buff;
+-	    buff = Sprintf(title_str, s);
+-	    if (buff->length > 1024) {
+-		Strtruncate(buff, 1024);
+-	    }
+-	    SetConsoleTitle(buff->ptr);
+-	}
+-	else if (isLocalConsole || !isWinConsole)
+-#endif
+         fprintf(ttyf, title_str, s);
+     }
+ }
diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index 73e82859bf63..fdc99ce10fc6 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -66,7 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./RAND_egd.libressl.patch
     ./https.patch
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isCygwin ./fix-cygwin-build.patch;
 
   postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
     ln -s ${mktable}/bin/mktable mktable
@@ -117,6 +118,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = false;
 
+  allowedImpureDLLs = [
+    "USER32.dll"
+    "GDI32.dll"
+    "gdiplus.dll"
+  ];
+
   passthru.tests.version = testers.testVersion {
     inherit (finalAttrs) version;
     package = w3m;
