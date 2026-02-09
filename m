From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] dovecot_pigeonhole_2_4: init at 2.4.2
Date: Mon, 09 Feb 2026 09:59:48 +0000
Message-ID: <488676.patch.12884494da12@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676/commits/12884494da12b3786ffb42d29ec074fc4631ba8a
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jappie3 <jappie3+git@jappie.dev>
---
 pkgs/by-name/do/dovecot/generic.nix           | 10 ++-
 pkgs/by-name/do/dovecot_pigeonhole/0.5.nix    | 10 +++
 pkgs/by-name/do/dovecot_pigeonhole/2.4.nix    | 17 +++++
 .../by-name/do/dovecot_pigeonhole/generic.nix | 66 +++++++++++++++++++
 .../by-name/do/dovecot_pigeonhole/package.nix | 52 ---------------
 pkgs/top-level/all-packages.nix               | 10 ++-
 6 files changed, 109 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/do/dovecot_pigeonhole/0.5.nix
 create mode 100644 pkgs/by-name/do/dovecot_pigeonhole/2.4.nix
 create mode 100644 pkgs/by-name/do/dovecot_pigeonhole/generic.nix
 delete mode 100644 pkgs/by-name/do/dovecot_pigeonhole/package.nix

diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
index f57ed92c4f0c..505e9e893de2 100644
--- a/pkgs/by-name/do/dovecot/generic.nix
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -33,6 +33,7 @@
   fetchpatch,
   rpcsvc-proto,
   libtirpc,
+  dovecot_pigeonhole,
   withApparmor ? false,
   libapparmor,
   withLDAP ? true,
@@ -216,8 +217,11 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.unix;
   };
-  passthru.tests = {
-    opensmtpd-interaction = nixosTests.opensmtpd;
-    inherit (nixosTests) dovecot;
+  passthru = {
+    inherit dovecot_pigeonhole;
+    tests = {
+      opensmtpd-interaction = nixosTests.opensmtpd;
+      inherit (nixosTests) dovecot;
+    };
   };
 })
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/0.5.nix b/pkgs/by-name/do/dovecot_pigeonhole/0.5.nix
new file mode 100644
index 000000000000..4de2e7419269
--- /dev/null
+++ b/pkgs/by-name/do/dovecot_pigeonhole/0.5.nix
@@ -0,0 +1,10 @@
+import ./generic.nix {
+  version = "0.5.21.1";
+  url =
+    {
+      version,
+      dovecotMajorMinor,
+    }:
+    "https://pigeonhole.dovecot.org/releases/${dovecotMajorMinor}/dovecot-${dovecotMajorMinor}-pigeonhole-${version}.tar.gz";
+  hash = "sha256-andOWZmgWYIPATEk0V+mHmReL+quG81azwPkBMoo9OE=";
+}
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/2.4.nix b/pkgs/by-name/do/dovecot_pigeonhole/2.4.nix
new file mode 100644
index 000000000000..76e88ca921f7
--- /dev/null
+++ b/pkgs/by-name/do/dovecot_pigeonhole/2.4.nix
@@ -0,0 +1,17 @@
+import ./generic.nix {
+  version = "2.4.2";
+  url =
+    {
+      version,
+      dovecotMajorMinor,
+    }:
+    "https://pigeonhole.dovecot.org/releases/${dovecotMajorMinor}/dovecot-pigeonhole-${version}.tar.gz";
+  hash = "sha256-nXiBii9LGe6VkGKkUBpvlntuvkQbqhAOqeSwwJb/ghE=";
+  patches = fetchpatch: [
+    # https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3066016707
+    (fetchpatch {
+      url = "https://github.com/dovecot/pigeonhole/commit/517d74aa1d98b853b72608ce722bc58009c0f4a9.patch";
+      hash = "sha256-BLBz9ZhOGEIIitnXG0uM6bZBRNnQBy4K2IJlh1+Un50=";
+    })
+  ];
+}
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
new file mode 100644
index 000000000000..430e5ba477fd
--- /dev/null
+++ b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
@@ -0,0 +1,66 @@
+{
+  version,
+  url,
+  hash,
+  patches ? _: [ ],
+}:
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  fetchzip,
+  dovecot,
+  openssl,
+}:
+let
+  dovecotMajorMinor = lib.versions.majorMinor dovecot.version;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dovecot-pigeonhole";
+  inherit version;
+
+  src = fetchzip {
+    url = url {
+      inherit (finalAttrs) version;
+      inherit dovecotMajorMinor;
+    };
+    inherit hash;
+  };
+
+  patches = patches fetchpatch;
+
+  buildInputs = [
+    dovecot
+    openssl
+  ];
+
+  preConfigure = ''
+    substituteInPlace src/managesieve/managesieve-settings.c --replace \
+      ".executable = \"managesieve\"" \
+      ".executable = \"$out/libexec/dovecot/managesieve\""
+    substituteInPlace src/managesieve-login/managesieve-login-settings.c --replace \
+      ".executable = \"managesieve-login\"" \
+      ".executable = \"$out/libexec/dovecot/managesieve-login\""
+  '';
+
+  configureFlags = [
+    "--with-dovecot=${dovecot}/lib/dovecot"
+    "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
+    "--without-dovecot-install-dirs"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://pigeonhole.dovecot.org/";
+    description = "Sieve plugin for the Dovecot IMAP server";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [
+      das_j
+      helsinki-Jo
+      jappie3
+      prince213
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/package.nix b/pkgs/by-name/do/dovecot_pigeonhole/package.nix
deleted file mode 100644
index 90d50c6d5d20..000000000000
--- a/pkgs/by-name/do/dovecot_pigeonhole/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  dovecot,
-  openssl,
-}:
-let
-  dovecotMajorMinor = lib.versions.majorMinor dovecot.version;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dovecot-pigeonhole";
-  version = "0.5.21.1";
-
-  src = fetchurl {
-    url = "https://pigeonhole.dovecot.org/releases/${dovecotMajorMinor}/dovecot-${dovecotMajorMinor}-pigeonhole-${finalAttrs.version}.tar.gz";
-    hash = "sha256-A3fbKEtiByPeBgQxEV+y53keHfQyFBGvcYIB1pJcRpI=";
-  };
-
-  buildInputs = [
-    dovecot
-    openssl
-  ];
-
-  preConfigure = ''
-    substituteInPlace src/managesieve/managesieve-settings.c --replace \
-      ".executable = \"managesieve\"" \
-      ".executable = \"$out/libexec/dovecot/managesieve\""
-    substituteInPlace src/managesieve-login/managesieve-login-settings.c --replace \
-      ".executable = \"managesieve-login\"" \
-      ".executable = \"$out/libexec/dovecot/managesieve-login\""
-  '';
-
-  configureFlags = [
-    "--with-dovecot=${dovecot}/lib/dovecot"
-    "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
-    "--without-dovecot-install-dirs"
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://pigeonhole.dovecot.org/";
-    description = "Sieve plugin for the Dovecot IMAP server";
-    license = lib.licenses.lgpl21Only;
-    maintainers = with lib.maintainers; [
-      das_j
-      helsinki-Jo
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d82bd0084a5..c8372b619dde 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8098,10 +8098,18 @@ with pkgs;
 
   dodgy = with python3Packages; toPythonApplication dodgy;
 
-  dovecot_2_3 = callPackage ../by-name/do/dovecot/2.3.nix { };
+  dovecot_2_3 = callPackage ../by-name/do/dovecot/2.3.nix {
+    dovecot_pigeonhole = dovecot_pigeonhole_0_5;
+  };
   dovecot_2_4 = callPackage ../by-name/do/dovecot/2.4.nix { };
   dovecot = dovecot_2_4;
 
+  dovecot_pigeonhole_0_5 = callPackage ../by-name/do/dovecot_pigeonhole/0.5.nix {
+    dovecot = dovecot_2_3;
+  };
+  dovecot_pigeonhole_2_4 = callPackage ../by-name/do/dovecot_pigeonhole/2.4.nix { };
+  dovecot_pigeonhole = dovecot_pigeonhole_2_4;
+
   inherit (callPackages ../servers/firebird { })
     firebird_4
     firebird_3
