From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/31] wavm: move to by-name
Date: Thu, 21 Aug 2025 08:34:10 +0000
Message-ID: <435514.patch.cc7d944ec69b@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/cc7d944ec69bb192565ce6858bbfa36f8cd52fad
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wavm/package.nix              | 32 +++++++++++++++++++
 .../development/interpreters/wavm/default.nix | 32 -------------------
 pkgs/top-level/all-packages.nix               |  4 ---
 3 files changed, 32 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/wa/wavm/package.nix
 delete mode 100644 pkgs/development/interpreters/wavm/default.nix

diff --git a/pkgs/by-name/wa/wavm/package.nix b/pkgs/by-name/wa/wavm/package.nix
new file mode 100644
index 000000000000..d56fba46cb56
--- /dev/null
+++ b/pkgs/by-name/wa/wavm/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  llvmPackages_12,
+  fetchFromGitHub,
+  cmake,
+}:
+
+llvmPackages_12.stdenv.mkDerivation (finalAttrs: {
+  pname = "wavm";
+  version = "2022-05-14";
+
+  src = fetchFromGitHub {
+    owner = "WAVM";
+    repo = "WAVM";
+    rev = "nightly/${finalAttrs.version}";
+    hash = "sha256-SHz+oOOkwvVZucJYFSyZc3MnOAy1VatspmZmOAXYAWA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    llvmPackages_12.llvm
+  ];
+
+  meta = with lib; {
+    description = "WebAssembly Virtual Machine";
+    mainProgram = "wavm";
+    homepage = "https://wavm.github.io";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ereslibre ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/development/interpreters/wavm/default.nix b/pkgs/development/interpreters/wavm/default.nix
deleted file mode 100644
index 82ee3fee4eb6..000000000000
--- a/pkgs/development/interpreters/wavm/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  llvmPackages,
-  fetchFromGitHub,
-  cmake,
-}:
-
-llvmPackages.stdenv.mkDerivation (finalAttrs: {
-  pname = "wavm";
-  version = "2022-05-14";
-
-  src = fetchFromGitHub {
-    owner = "WAVM";
-    repo = "WAVM";
-    rev = "nightly/${finalAttrs.version}";
-    hash = "sha256-SHz+oOOkwvVZucJYFSyZc3MnOAy1VatspmZmOAXYAWA=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    llvmPackages.llvm
-  ];
-
-  meta = with lib; {
-    description = "WebAssembly Virtual Machine";
-    mainProgram = "wavm";
-    homepage = "https://wavm.github.io";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ ereslibre ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6156084c5935..629cd6b8794b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15773,10 +15773,6 @@ with pkgs;
     llvmPackages = llvmPackages_18;
   };
 
-  wavm = callPackage ../development/interpreters/wavm {
-    llvmPackages = llvmPackages_12;
-  };
-
   wibo = pkgsi686Linux.callPackage ../applications/emulators/wibo { };
 
   winePackagesFor =
