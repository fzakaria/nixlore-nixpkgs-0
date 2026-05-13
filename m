From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] cohomcalg: init at 0.32
Date: Wed, 13 May 2026 19:07:55 +0000
Message-ID: <519886.patch.36160449fff7@nixpkgs.nixlore.dev>
In-Reply-To: <519886@nixpkgs.nixlore.dev>
References: <519886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519886/commits/36160449fff708bc51ff64ca82d2e6eacc31168d
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9154ee9bcc5610e83ddd89e5c6e0dcf23f3edd29)
---
 pkgs/by-name/co/cohomcalg/fix-compilers.patch | 25 +++++++++
 pkgs/by-name/co/cohomcalg/package.nix         | 53 +++++++++++++++++++
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/co/cohomcalg/fix-compilers.patch
 create mode 100644 pkgs/by-name/co/cohomcalg/package.nix

diff --git a/pkgs/by-name/co/cohomcalg/fix-compilers.patch b/pkgs/by-name/co/cohomcalg/fix-compilers.patch
new file mode 100644
index 000000000000..f4359ca17074
--- /dev/null
+++ b/pkgs/by-name/co/cohomcalg/fix-compilers.patch
@@ -0,0 +1,25 @@
+diff --git a/Makefile b/Makefile
+--- a/Makefile
++++ b/Makefile
+@@ -5,9 +5,10 @@
+ #########################################################################
+ 
+ # compilers & flags
+-CC        := g++
++CC        ?= gcc
++CXX       ?= g++
+ CFLAGS    := -O3
+-LD        := g++
++LD        := $(CXX)
+ # Note: (1) If you want to enforce 32-bit or 64-bit compilation, 
+ #           add "-m32" or "-m64" to both CFLAGS and LDFLAGS.
+ #       (2) If you want to enforce a static linking of all libraries 
+@@ -35,7 +36,7 @@ vpath %.cpp $(COHOMCALG_SRC_DIR)
+ # macros for .c/.cpp dirs
+ define make-goal-cpp
+ $1/%.o: %.cpp
+-	$(CC) $(INCLUDES) $(DEFS) $(CPPFLAGS) $(CXXFLAGS) -c $$< -o $$@
++	$(CXX) $(INCLUDES) $(DEFS) $(CPPFLAGS) $(CXXFLAGS) -c $$< -o $$@
+ endef
+ 
+ define make-goal-c
diff --git a/pkgs/by-name/co/cohomcalg/package.nix b/pkgs/by-name/co/cohomcalg/package.nix
new file mode 100644
index 000000000000..de7f1bf24843
--- /dev/null
+++ b/pkgs/by-name/co/cohomcalg/package.nix
@@ -0,0 +1,53 @@
+{
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  stdenv,
+
+  versionCheckHook,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cohomcalg";
+  version = "0.32";
+
+  src = fetchFromGitHub {
+    owner = "BenjaminJurke";
+    repo = "cohomCalg";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9kKKfb8STiCjaHiWgYEQsERNTnOXlwN8axIBJHg43zk=";
+  };
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/BenjaminJurke/cohomCalg/commit/7aa864b5655c91eb2afc79c419bbf2bf8a4f791b.diff";
+      hash = "sha256-JteQ3m2ELmMHaWCN9Sm954KKDn0ax8TywtbQ3dBWk80=";
+    })
+    ./fix-compilers.patch
+  ];
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -D bin/cohomcalg $out/bin/cohomcalg
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  meta = {
+    mainProgram = "cohomcalg";
+    description = "Software package for computation of sheaf cohomologies for line bundles on toric varieties";
+    homepage = "https://github.com/BenjaminJurke/cohomCalg";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ coolcuber ];
+  };
+})
