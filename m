From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] mkpasswd: migrate to by-name
Date: Sun, 25 Oct 2026 02:02:46 +0000
Message-ID: <578599.patch.00b230e80d7f@nixpkgs.nixlore.dev>
In-Reply-To: <578599@nixpkgs.nixlore.dev>
References: <578599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578599/commits/00b230e80d7f8e380946ef1e04038a23a5a94a0e
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkpasswd/package.nix     | 38 ++++++++++++++++++++++++
 pkgs/tools/security/mkpasswd/default.nix | 37 -----------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 38 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/mk/mkpasswd/package.nix
 delete mode 100644 pkgs/tools/security/mkpasswd/default.nix

diff --git a/pkgs/by-name/mk/mkpasswd/package.nix b/pkgs/by-name/mk/mkpasswd/package.nix
new file mode 100644
index 000000000000..6a0be76d78a5
--- /dev/null
+++ b/pkgs/by-name/mk/mkpasswd/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  whois,
+  libxcrypt,
+  perl,
+  pkg-config,
+}:
+
+stdenv.mkDerivation {
+  pname = "mkpasswd";
+  inherit (whois) version src patches;
+
+  nativeBuildInputs = [
+    perl
+    pkg-config
+  ];
+  buildInputs = [ libxcrypt ];
+
+  inherit (whois) preConfigure;
+  buildPhase = "make mkpasswd";
+  installPhase = "make install-mkpasswd";
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  meta = {
+    homepage = "https://packages.qa.debian.org/w/whois.html";
+    description = "Overfeatured front-end to crypt, from the Debian whois package";
+    mainProgram = "mkpasswd";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ fpletz ];
+    platforms = lib.platforms.unix;
+    priority = -10;
+  };
+}
diff --git a/pkgs/tools/security/mkpasswd/default.nix b/pkgs/tools/security/mkpasswd/default.nix
deleted file mode 100644
index 9f2e36ed7bd0..000000000000
--- a/pkgs/tools/security/mkpasswd/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  whois,
-  libxcrypt,
-  perl,
-  pkg-config,
-}:
-
-stdenv.mkDerivation {
-  pname = "mkpasswd";
-  inherit (whois) version src patches;
-
-  nativeBuildInputs = [
-    perl
-    pkg-config
-  ];
-  buildInputs = [ libxcrypt ];
-
-  inherit (whois) preConfigure;
-  buildPhase = "make mkpasswd";
-  installPhase = "make install-mkpasswd";
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  meta = {
-    homepage = "https://packages.qa.debian.org/w/whois.html";
-    description = "Overfeatured front-end to crypt, from the Debian whois package";
-    mainProgram = "mkpasswd";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ fpletz ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c14897fa489..ce44ac5a7035 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2377,8 +2377,6 @@ with pkgs;
     withMinimal = false;
   };
 
-  mkpasswd = hiPrio (callPackage ../tools/security/mkpasswd { });
-
   molecule = with python3Packages; toPythonApplication molecule;
 
   moreutils = callPackage ../tools/misc/moreutils {
