From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.libscanbuild: init at 19.1.7
Date: Wed, 16 Jul 2025 22:03:02 +0000
Message-ID: <425936.patch.15e4bf1a47f5@nixpkgs.nixlore.dev>
In-Reply-To: <425936@nixpkgs.nixlore.dev>
References: <425936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425936/commits/15e4bf1a47f5363cce529c9ebe27ac40dc4c312f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libscanbuild/default.nix   | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/libscanbuild/default.nix

diff --git a/pkgs/development/python-modules/libscanbuild/default.nix b/pkgs/development/python-modules/libscanbuild/default.nix
new file mode 100644
index 000000000000..667c7e162e77
--- /dev/null
+++ b/pkgs/development/python-modules/libscanbuild/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  llvmPackages,
+  buildPythonPackage,
+  libear,
+}:
+let
+  inherit (llvmPackages) clang-unwrapped;
+in
+buildPythonPackage rec {
+  pname = "libscanbuild";
+  inherit (clang-unwrapped) version;
+
+  format = "other";
+
+  src = clang-unwrapped.lib + "/lib/libscanbuild";
+
+  dontUnpack = true;
+
+  dependencies = [
+    libear
+  ];
+
+  installPhase = ''
+    LIBPATH="$(toPythonPath "$out")/libscanbuild"
+    mkdir -p "$LIBPATH"
+
+    cp -r "$src/"* "$LIBPATH"
+  '';
+
+  pythonImportsCheck = [ "libscanbuild" ];
+
+  meta = {
+    description = "Captures all child process creation and log information about it";
+    homepage = "https://github.com/llvm/llvm-project/tree/llvmorg-${version}/clang/tools/scan-build-py/lib/libscanbuild";
+    license = with lib.licenses; [
+      asl20
+      llvm-exception
+    ];
+    maintainers = with lib.maintainers; [ RossSmyth ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6b8ea3651d6..757061a25fef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8175,6 +8175,8 @@ self: super: with self; {
     }
   );
 
+  libscanbuild = callPackage ../development/python-modules/libscanbuild { };
+
   libselinux = lib.pipe pkgs.libselinux [
     toPythonModule
     (
