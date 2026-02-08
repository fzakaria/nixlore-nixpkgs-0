From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] b43-fwcutter: refactor and rename from b43FirmwareCutter
Date: Sun, 08 Feb 2026 14:26:42 +0000
Message-ID: <488351.patch.bbb0cc892409@nixpkgs.nixlore.dev>
In-Reply-To: <488351@nixpkgs.nixlore.dev>
References: <488351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488351/commits/bbb0cc89240948881507d6307a778b9a43d9569d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

b43-fwcutter is the upstream package name.
It also happens to not break the no uppercase package naming rule.
---
 .../b4/b43-fwcutter/no-root-install.patch     | 18 +++++++++++
 pkgs/by-name/b4/b43-fwcutter/package.nix      | 30 +++++++++++++++++++
 .../b43FirmwareCutter/no-root-install.patch   | 18 -----------
 pkgs/by-name/b4/b43FirmwareCutter/package.nix | 30 -------------------
 .../linux/firmware/b43-firmware/5.1.138.nix   |  4 +--
 .../firmware/b43-firmware/6.30.163.46.nix     |  4 +--
 pkgs/top-level/aliases.nix                    |  1 +
 7 files changed, 53 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/b4/b43-fwcutter/no-root-install.patch
 create mode 100644 pkgs/by-name/b4/b43-fwcutter/package.nix
 delete mode 100644 pkgs/by-name/b4/b43FirmwareCutter/no-root-install.patch
 delete mode 100644 pkgs/by-name/b4/b43FirmwareCutter/package.nix

diff --git a/pkgs/by-name/b4/b43-fwcutter/no-root-install.patch b/pkgs/by-name/b4/b43-fwcutter/no-root-install.patch
new file mode 100644
index 000000000000..578812e0ad0b
--- /dev/null
+++ b/pkgs/by-name/b4/b43-fwcutter/no-root-install.patch
@@ -0,0 +1,18 @@
+diff -Naur b43-fwcutter-015-orig/Makefile b43-fwcutter-015/Makefile
+--- b43-fwcutter-015-orig/Makefile	2011-08-21 08:17:01.000000000 -0400
++++ b43-fwcutter-015/Makefile	2012-07-13 17:57:53.002154557 -0400
+@@ -51,10 +51,10 @@
+ 	$(QUIET_CC) $(CFLAGS) -o $(BIN) $(call OBJS,$(SRCS)) $(LDFLAGS)
+ 
+ install: all
+-	install -d -o 0 -g 0 -m 755 $(PREFIX)/bin/
+-	install -o 0 -g 0 -m 755 $(BIN) $(PREFIX)/bin/
+-	install -d -o 0 -g 0 -m 755 $(PREFIX)/man/man1/
+-	install -o 0 -g 0 -m 644 $(BIN).1 $(PREFIX)/man/man1/
++	install -d -m 755 $(PREFIX)/bin/
++	install -m 755 $(BIN) $(PREFIX)/bin/
++	install -d -m 755 $(PREFIX)/man/man1/
++	install -m 644 $(BIN).1 $(PREFIX)/man/man1/
+ 
+ clean:
+ 	-rm -Rf obj dep *.orig *.rej *~
diff --git a/pkgs/by-name/b4/b43-fwcutter/package.nix b/pkgs/by-name/b4/b43-fwcutter/package.nix
new file mode 100644
index 000000000000..139757343a61
--- /dev/null
+++ b/pkgs/by-name/b4/b43-fwcutter/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "b43-fwcutter";
+  version = "019";
+
+  src = fetchurl {
+    url = "https://bues.ch/b43/fwcutter/b43-fwcutter-${finalAttrs.version}.tar.bz2";
+    sha256 = "1ki1f5fy3yrw843r697f8mqqdz0pbsbqnvg4yzkhibpn1lqqbsnn";
+  };
+
+  patches = [ ./no-root-install.patch ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  meta = {
+    description = "Firmware extractor for cards supported by the b43 kernel module";
+    mainProgram = "b43-fwcutter";
+    homepage = "https://wireless.docs.kernel.org/en/latest/en/users/drivers/b43.html";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/b4/b43FirmwareCutter/no-root-install.patch b/pkgs/by-name/b4/b43FirmwareCutter/no-root-install.patch
deleted file mode 100644
index 578812e0ad0b..000000000000
--- a/pkgs/by-name/b4/b43FirmwareCutter/no-root-install.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff -Naur b43-fwcutter-015-orig/Makefile b43-fwcutter-015/Makefile
---- b43-fwcutter-015-orig/Makefile	2011-08-21 08:17:01.000000000 -0400
-+++ b43-fwcutter-015/Makefile	2012-07-13 17:57:53.002154557 -0400
-@@ -51,10 +51,10 @@
- 	$(QUIET_CC) $(CFLAGS) -o $(BIN) $(call OBJS,$(SRCS)) $(LDFLAGS)
- 
- install: all
--	install -d -o 0 -g 0 -m 755 $(PREFIX)/bin/
--	install -o 0 -g 0 -m 755 $(BIN) $(PREFIX)/bin/
--	install -d -o 0 -g 0 -m 755 $(PREFIX)/man/man1/
--	install -o 0 -g 0 -m 644 $(BIN).1 $(PREFIX)/man/man1/
-+	install -d -m 755 $(PREFIX)/bin/
-+	install -m 755 $(BIN) $(PREFIX)/bin/
-+	install -d -m 755 $(PREFIX)/man/man1/
-+	install -m 644 $(BIN).1 $(PREFIX)/man/man1/
- 
- clean:
- 	-rm -Rf obj dep *.orig *.rej *~
diff --git a/pkgs/by-name/b4/b43FirmwareCutter/package.nix b/pkgs/by-name/b4/b43FirmwareCutter/package.nix
deleted file mode 100644
index b590b3ab6408..000000000000
--- a/pkgs/by-name/b4/b43FirmwareCutter/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "b43-fwcutter";
-  version = "019";
-
-  src = fetchurl {
-    url = "https://bues.ch/b43/fwcutter/b43-fwcutter-${finalAttrs.version}.tar.bz2";
-    sha256 = "1ki1f5fy3yrw843r697f8mqqdz0pbsbqnvg4yzkhibpn1lqqbsnn";
-  };
-
-  patches = [ ./no-root-install.patch ];
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "CC=${stdenv.cc.targetPrefix}cc"
-  ];
-
-  meta = {
-    description = "Firmware extractor for cards supported by the b43 kernel module";
-    mainProgram = "b43-fwcutter";
-    homepage = "http://wireless.kernel.org/en/users/Drivers/b43";
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/os-specific/linux/firmware/b43-firmware/5.1.138.nix b/pkgs/os-specific/linux/firmware/b43-firmware/5.1.138.nix
index 62ba72222d4b..9b6070005f45 100644
--- a/pkgs/os-specific/linux/firmware/b43-firmware/5.1.138.nix
+++ b/pkgs/os-specific/linux/firmware/b43-firmware/5.1.138.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  b43FirmwareCutter,
+  b43-fwcutter,
 }:
 
 let
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation {
     sha256 = "0vz4ka8gycf72gmnaq61k8rh8y17j1wm2k3fidxvcqjvmix0drzi";
   };
 
-  nativeBuildInputs = [ b43FirmwareCutter ];
+  nativeBuildInputs = [ b43-fwcutter ];
 
   installPhase = ''
     mkdir -p $out/lib/firmware
diff --git a/pkgs/os-specific/linux/firmware/b43-firmware/6.30.163.46.nix b/pkgs/os-specific/linux/firmware/b43-firmware/6.30.163.46.nix
index b85f5f60385c..67c2d4706965 100644
--- a/pkgs/os-specific/linux/firmware/b43-firmware/6.30.163.46.nix
+++ b/pkgs/os-specific/linux/firmware/b43-firmware/6.30.163.46.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  b43FirmwareCutter,
+  b43-fwcutter,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -14,7 +14,7 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "0baw6gcnrhxbb447msv34xg6rmlcj0gm3ahxwvdwfcvq4xmknz50";
   };
 
-  nativeBuildInputs = [ b43FirmwareCutter ];
+  nativeBuildInputs = [ b43-fwcutter ];
 
   sourceRoot = ".";
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..8e6832bdb28a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -343,6 +343,7 @@ mapAliases {
   aws-shell = throw "'aws-shell' has been removed because it is unmaintained upstream"; # Added 2026-01-18
   aws_mturk_clt = throw "'aws_mturk_clt' has been removed due to being unmaintained upstream. Use 'awscli' with 'mturk' subcommands instead."; # Added 2026-01-19
   axmldec = throw "'axmldec' has been removed as it was broken and unmaintained for 8 years"; # Added 2025-05-17
+  b43FirmwareCutter = warnAlias "'b43FirmwareCutter' has been renamed to 'b43-fwcutter'" b43-fwcutter; # Added 2026-02-08
   backlight-auto = throw "'backlight-auto' has been removed as it relies on Zig 0.12 which has been dropped."; # Added 2025-08-22
   badtouch = throw "'badtouch' has been renamed to/replaced by 'authoscope'"; # Converted to throw 2025-10-27
   bandwidth = throw "'bandwidth' has been removed due to lack of maintenance"; # Added 2025-09-01
