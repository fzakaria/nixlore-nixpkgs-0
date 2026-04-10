From: "MaxHearnden" <maxoscarhearnden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] uml-utilities: init at 20070815.4-2.1
Date: Fri, 10 Apr 2026 13:41:25 +0000
Message-ID: <508618.patch.5372096c811e@nixpkgs.nixlore.dev>
In-Reply-To: <508618@nixpkgs.nixlore.dev>
References: <508618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508618/commits/5372096c811e9070d3677379c8d654812f336c1f
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../um/uml-utilities/install-fix.patch        | 23 +++++++++
 pkgs/by-name/um/uml-utilities/package.nix     | 49 +++++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/um/uml-utilities/install-fix.patch
 create mode 100644 pkgs/by-name/um/uml-utilities/package.nix

diff --git a/pkgs/by-name/um/uml-utilities/install-fix.patch b/pkgs/by-name/um/uml-utilities/install-fix.patch
new file mode 100644
index 000000000000..a0cb34926093
--- /dev/null
+++ b/pkgs/by-name/um/uml-utilities/install-fix.patch
@@ -0,0 +1,23 @@
+diff --git a/humfsify/Makefile b/humfsify/Makefile
+index 61a283f..8816da7 100644
+--- a/humfsify/Makefile
++++ b/humfsify/Makefile
+@@ -4,7 +4,7 @@ all:
+ 
+ install:
+ 	install -d $(DESTDIR)$(BIN_DIR)
+-	install -o 0755 $(BIN) $(DESTDIR)$(BIN_DIR)
++	install -m 0755 $(BIN) $(DESTDIR)$(BIN_DIR)
+ 
+ clean:
+ 	rm -f *~
+diff --git a/uml_net/Makefile b/uml_net/Makefile
+index f877845..d0ca7ed 100644
+--- a/uml_net/Makefile
++++ b/uml_net/Makefile
+@@ -22,4 +22,4 @@ clean :
+ 
+ install : $(BIN)
+ 	install -d $(DESTDIR)$(BIN_DIR)
+-	install -s -m 04755 $(BIN) $(DESTDIR)$(BIN_DIR)
++	install -s -m 755 $(BIN) $(DESTDIR)$(BIN_DIR)
diff --git a/pkgs/by-name/um/uml-utilities/package.nix b/pkgs/by-name/um/uml-utilities/package.nix
new file mode 100644
index 000000000000..6b9b7e14544b
--- /dev/null
+++ b/pkgs/by-name/um/uml-utilities/package.nix
@@ -0,0 +1,49 @@
+{
+  fetchFromGitLab,
+  fuse,
+  lib,
+  readline,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "uml-utilities";
+  version = "20070815.4-2.1";
+
+  src = fetchFromGitLab {
+    owner = "uml-team";
+    repo = "uml-utilities";
+    domain = "salsa.debian.org";
+    tag = "debian/${finalAttrs.version}";
+    hash = "sha256-x9Aw73IcvYqfG4xMWUiMDLQPriuQ9qla98gIC9kXvY4=";
+  };
+
+  makeFlags = [
+    "BIN_DIR=$(out)/bin"
+    "LIB_DIR=$(lib)/lib/uml"
+    "SBIN_DIR=$(out)/bin"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-DFUSE_USE_VERSION=25";
+
+  buildInputs = [
+    fuse
+    readline
+  ];
+
+  patches = [
+    ./install-fix.patch
+  ];
+
+  outputs = [
+    "out"
+    "lib"
+  ];
+
+  meta = {
+    description = "Tools for use with User Mode Linux";
+    maintainers = with lib.maintainers; [
+      maxhearnden
+    ];
+  };
+})
