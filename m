From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl-impersonate-ff: fix build with cmake 4
Date: Fri, 24 Oct 2025 02:24:03 +0000
Message-ID: <455108.patch.0120f885c207@nixpkgs.nixlore.dev>
In-Reply-To: <455108@nixpkgs.nixlore.dev>
References: <455108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455108/commits/0120f885c207908633343e68c6b20ec15da002d2
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../curl-impersonate-0.6.1-apply-brotli-cmake.patch  | 12 ++++++++++++
 pkgs/by-name/cu/curl-impersonate/firefox/default.nix | 11 ++++++++++-
 2 files changed, 22 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/cu/curl-impersonate/firefox/curl-impersonate-0.6.1-apply-brotli-cmake.patch

diff --git a/pkgs/by-name/cu/curl-impersonate/firefox/curl-impersonate-0.6.1-apply-brotli-cmake.patch b/pkgs/by-name/cu/curl-impersonate/firefox/curl-impersonate-0.6.1-apply-brotli-cmake.patch
new file mode 100644
index 000000000000..c37fea55d284
--- /dev/null
+++ b/pkgs/by-name/cu/curl-impersonate/firefox/curl-impersonate-0.6.1-apply-brotli-cmake.patch
@@ -0,0 +1,12 @@
+diff --git a/Makefile.in b/Makefile.in
+index daed8c3..9a45245 100644
+--- a/Makefile.in
++++ b/Makefile.in
+@@ -178,6 +178,7 @@ brotli-$(BROTLI_VERSION).tar.gz:
+ 
+ $(brotli_static_libs): brotli-$(BROTLI_VERSION).tar.gz
+ 	tar xf brotli-$(BROTLI_VERSION).tar.gz
++	patch -d brotli-$(BROTLI_VERSION) -p1 < $(BROTLI_CMAKE_PATCH)
+ 	cd brotli-$(BROTLI_VERSION)
+ 	mkdir -p out
+ 	cd out
diff --git a/pkgs/by-name/cu/curl-impersonate/firefox/default.nix b/pkgs/by-name/cu/curl-impersonate/firefox/default.nix
index c82f81e4a4df..d8d888b51ef8 100644
--- a/pkgs/by-name/cu/curl-impersonate/firefox/default.nix
+++ b/pkgs/by-name/cu/curl-impersonate/firefox/default.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation rec {
     # (can't just patchShebangs or substituteInPlace since makefile unpacks it)
     ./curl-impersonate-0.6.1-fix-command-paths.patch
 
+    # Patch brotli to allow building with CMake 4
+    ./curl-impersonate-0.6.1-apply-brotli-cmake.patch
+
     # SOCKS5 heap buffer overflow - https://curl.se/docs/CVE-2023-38545.html
     (fetchpatch {
       name = "curl-impersonate-patch-cve-2023-38545.patch";
@@ -53,7 +56,13 @@ stdenv.mkDerivation rec {
 
   # Disable blanket -Werror to fix build on `gcc-13` related to minor
   # warnings on `boringssl`.
-  env.NIX_CFLAGS_COMPILE = "-Wno-error";
+  env = {
+    NIX_CFLAGS_COMPILE = "-Wno-error";
+    BROTLI_CMAKE_PATCH = fetchpatch {
+      url = "https://github.com/google/brotli/commit/81dc1c86c3cf5adc387941b5a47b5a937659c9e8.patch";
+      hash = "sha256-T1SVRlpDO/i828unNB9Ss4jJKenvxh6rJ4UR9brL1M0=";
+    };
+  };
 
   strictDeps = true;
 
