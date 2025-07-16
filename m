From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.libear: init at 19.1.7
Date: Wed, 16 Jul 2025 22:03:01 +0000
Message-ID: <425936.patch.2e8ddbf7f359@nixpkgs.nixlore.dev>
In-Reply-To: <425936@nixpkgs.nixlore.dev>
References: <425936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425936/commits/2e8ddbf7f359265962579988e0995fa3cacc440f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libear/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/libear/default.nix

diff --git a/pkgs/development/python-modules/libear/default.nix b/pkgs/development/python-modules/libear/default.nix
new file mode 100644
index 000000000000..b1f00bc1e1aa
--- /dev/null
+++ b/pkgs/development/python-modules/libear/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  llvmPackages,
+  buildPythonPackage,
+}:
+let
+  inherit (llvmPackages) clang-unwrapped;
+in
+buildPythonPackage rec {
+  pname = "libear";
+  inherit (clang-unwrapped) version;
+
+  format = "other";
+
+  src = clang-unwrapped.lib + "/lib/libear";
+
+  dontUnpack = true;
+
+  installPhase = ''
+    LIBPATH="$(toPythonPath "$out")/libear"
+    mkdir -p "$LIBPATH"
+
+    install -t "$LIBPATH" $src/*
+  '';
+
+  pythonImportsCheck = [ "libear" ];
+
+  meta = {
+    description = "Hooks into build systems to listen to which files are opened";
+    homepage = "https://github.com/llvm/llvm-project/tree/llvmorg-${version}/clang/tools/scan-build-py/lib/libear";
+    license = with lib.licenses; [
+      asl20
+      llvm-exception
+    ];
+    maintainers = with lib.maintainers; [ RossSmyth ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da5ba1c36992..c6b8ea3651d6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8038,6 +8038,8 @@ self: super: with self; {
     (p: p.py)
   ];
 
+  libear = callPackage ../development/python-modules/libear { };
+
   libevdev = callPackage ../development/python-modules/libevdev { };
 
   libfdt = toPythonModule (
