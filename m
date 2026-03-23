From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oclgrind: init at 26.03.1
Date: Mon, 23 Mar 2026 08:24:15 +0000
Message-ID: <502477.patch.ee43d802e86d@nixpkgs.nixlore.dev>
In-Reply-To: <502477@nixpkgs.nixlore.dev>
References: <502477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502477/commits/ee43d802e86da6657d4ce7952111f58da1d76a6c
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oclgrind/package.nix | 42 ++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix           |  1 -
 2 files changed, 42 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/oc/oclgrind/package.nix

diff --git a/pkgs/by-name/oc/oclgrind/package.nix b/pkgs/by-name/oc/oclgrind/package.nix
new file mode 100644
index 000000000000..1c180f991ac5
--- /dev/null
+++ b/pkgs/by-name/oc/oclgrind/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  llvmPackages_22,
+  readline,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "oclgrind";
+  version = "26.03.1";
+
+  src = fetchFromGitHub {
+    owner = "jrprice";
+    repo = "oclgrind";
+    tag = "v${version}";
+    sha256 = "sha256-skly0JVwbqsC3YVwR+rUNlhNN2IdrcMsnTYh6HRE22s=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  nativeCheckInputs = [ python3 ];
+  buildInputs = [
+    llvmPackages_22.llvm
+    llvmPackages_22.clang-unwrapped
+    readline
+  ];
+
+  cmakeFlags = [
+    "-DCLANG_ROOT=${llvmPackages_22.clang-unwrapped}"
+    (lib.cmakeBool "CMAKE_SKIP_RPATH" true)
+  ];
+
+  meta = {
+    description = "OpenCL device simulator and debugger";
+    homepage = "https://github.com/jrprice/oclgrind";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ athas ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e3d12c9deb63..ec735dd14cf3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1935,7 +1935,6 @@ mapAliases {
   obexfs = throw "'obexfs'  has been removed as it was unmaintained upstream"; # Added 2026-05-31
   obliv-c = throw "obliv-c has been removed from Nixpkgs, as it has been unmaintained upstream for 4 years and does not build with supported GCC versions"; # Added 2025-08-18
   ocis = throw "'ocis' has been removed because the package was lagging three major versions behind upstream"; # added 2026-08-02
-  oclgrind = throw "oclgrind has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   oguri = throw "'oguri' has been removed from nixpkgs because the upstream repository was archived. Please see https://github.com/vilhalmer/oguri#notice-unmaintained for upstream's suggested replacements."; # Added 2026-05-04
   oil = throw "'oil' has been renamed to/replaced by 'oils-for-unix'"; # Converted to throw 2025-10-27
   olaris-server = throw "'olaris-server' has been removed as it failed to build since 2024"; # Added 2026-01-15
