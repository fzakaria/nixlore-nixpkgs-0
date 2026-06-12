From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iperf{2,3}: migrate to by-name
Date: Fri, 12 Jun 2026 16:27:04 +0000
Message-ID: <531077.patch.91f3bd4ea006@nixpkgs.nixlore.dev>
In-Reply-To: <531077@nixpkgs.nixlore.dev>
References: <531077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531077/commits/91f3bd4ea006a124a27694368064f7adcae4db43
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/ip/iperf2/package.nix | 36 ++++++++++++++++++++
 pkgs/by-name/ip/iperf3/package.nix | 53 ++++++++++++++++++++++++++++++
 pkgs/tools/networking/iperf/2.nix  | 36 --------------------
 pkgs/tools/networking/iperf/3.nix  | 53 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 5 files changed, 89 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/ip/iperf2/package.nix
 create mode 100644 pkgs/by-name/ip/iperf3/package.nix
 delete mode 100644 pkgs/tools/networking/iperf/2.nix
 delete mode 100644 pkgs/tools/networking/iperf/3.nix

diff --git a/pkgs/by-name/ip/iperf2/package.nix b/pkgs/by-name/ip/iperf2/package.nix
new file mode 100644
index 000000000000..15e393afa8b2
--- /dev/null
+++ b/pkgs/by-name/ip/iperf2/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "iperf";
+  version = "2.2.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "mirror://sourceforge/iperf2/files/iperf-${finalAttrs.version}.tar.gz";
+    hash = "sha256-dUqwp+KAM9vqgTCO9CS8ffTW4v4xtgzFNrYbUf772Ps=";
+  };
+
+  configureFlags = [ "--enable-fastsampling" ];
+
+  postInstall = ''
+    mv $out/bin/iperf $out/bin/iperf2
+    ln -s $out/bin/iperf2 $out/bin/iperf
+  '';
+
+  meta = {
+    homepage = "https://sourceforge.net/projects/iperf/";
+    description = "Tool to measure IP bandwidth using UDP or TCP";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ randomizedcoder ];
+
+    # prioritize iperf3
+    priority = 10;
+  };
+})
diff --git a/pkgs/by-name/ip/iperf3/package.nix b/pkgs/by-name/ip/iperf3/package.nix
new file mode 100644
index 000000000000..eabc0312af4c
--- /dev/null
+++ b/pkgs/by-name/ip/iperf3/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  openssl,
+  fetchpatch,
+  lksctp-tools,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "iperf";
+  version = "3.21";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://downloads.es.net/pub/iperf/iperf-${finalAttrs.version}.tar.gz";
+    hash = "sha256-ZW5EBevWIBId587KPq9DqI956huFfQQaagsTFIAazdg=";
+  };
+
+  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isLinux [ lksctp-tools ];
+  configureFlags = [ "--with-openssl=${openssl.dev}" ];
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+    "man"
+  ];
+
+  patches = lib.optionals stdenv.hostPlatform.isMusl [
+    (fetchpatch {
+      url = "https://git.alpinelinux.org/aports/plain/main/iperf3/remove-pg-flags.patch?id=7f979fc51ae31d5c695d8481ba84a4afc5080efb";
+      name = "remove-pg-flags.patch";
+      hash = "sha256-cT3etRWaNRQrw7Gz4oTp6L5SJdKI/lrDywhYelzVf3w=";
+    })
+  ];
+
+  postInstall = ''
+    ln -s $out/bin/iperf3 $out/bin/iperf
+    ln -s $man/share/man/man1/iperf3.1 $man/share/man/man1/iperf.1
+  '';
+
+  meta = {
+    homepage = "https://software.es.net/iperf/";
+    description = "Tool to measure IP bandwidth using UDP or TCP";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.bsd3;
+    mainProgram = "iperf3";
+    maintainers = with lib.maintainers; [ fpletz ];
+  };
+})
diff --git a/pkgs/tools/networking/iperf/2.nix b/pkgs/tools/networking/iperf/2.nix
deleted file mode 100644
index 15e393afa8b2..000000000000
--- a/pkgs/tools/networking/iperf/2.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "iperf";
-  version = "2.2.1";
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  src = fetchurl {
-    url = "mirror://sourceforge/iperf2/files/iperf-${finalAttrs.version}.tar.gz";
-    hash = "sha256-dUqwp+KAM9vqgTCO9CS8ffTW4v4xtgzFNrYbUf772Ps=";
-  };
-
-  configureFlags = [ "--enable-fastsampling" ];
-
-  postInstall = ''
-    mv $out/bin/iperf $out/bin/iperf2
-    ln -s $out/bin/iperf2 $out/bin/iperf
-  '';
-
-  meta = {
-    homepage = "https://sourceforge.net/projects/iperf/";
-    description = "Tool to measure IP bandwidth using UDP or TCP";
-    platforms = lib.platforms.unix;
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ randomizedcoder ];
-
-    # prioritize iperf3
-    priority = 10;
-  };
-})
diff --git a/pkgs/tools/networking/iperf/3.nix b/pkgs/tools/networking/iperf/3.nix
deleted file mode 100644
index eabc0312af4c..000000000000
--- a/pkgs/tools/networking/iperf/3.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  openssl,
-  fetchpatch,
-  lksctp-tools,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "iperf";
-  version = "3.21";
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  src = fetchurl {
-    url = "https://downloads.es.net/pub/iperf/iperf-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ZW5EBevWIBId587KPq9DqI956huFfQQaagsTFIAazdg=";
-  };
-
-  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isLinux [ lksctp-tools ];
-  configureFlags = [ "--with-openssl=${openssl.dev}" ];
-
-  outputs = [
-    "out"
-    "dev"
-    "lib"
-    "man"
-  ];
-
-  patches = lib.optionals stdenv.hostPlatform.isMusl [
-    (fetchpatch {
-      url = "https://git.alpinelinux.org/aports/plain/main/iperf3/remove-pg-flags.patch?id=7f979fc51ae31d5c695d8481ba84a4afc5080efb";
-      name = "remove-pg-flags.patch";
-      hash = "sha256-cT3etRWaNRQrw7Gz4oTp6L5SJdKI/lrDywhYelzVf3w=";
-    })
-  ];
-
-  postInstall = ''
-    ln -s $out/bin/iperf3 $out/bin/iperf
-    ln -s $man/share/man/man1/iperf3.1 $man/share/man/man1/iperf.1
-  '';
-
-  meta = {
-    homepage = "https://software.es.net/iperf/";
-    description = "Tool to measure IP bandwidth using UDP or TCP";
-    platforms = lib.platforms.unix;
-    license = lib.licenses.bsd3;
-    mainProgram = "iperf3";
-    maintainers = with lib.maintainers; [ fpletz ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8944205f1b1f..5aaafff6850d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2408,8 +2408,6 @@ with pkgs;
 
   iocsearcher = with python3Packages; toPythonApplication iocsearcher;
 
-  iperf2 = callPackage ../tools/networking/iperf/2.nix { };
-  iperf3 = callPackage ../tools/networking/iperf/3.nix { };
   iperf = iperf3;
 
   i-pi = with python3Packages; toPythonApplication i-pi;
