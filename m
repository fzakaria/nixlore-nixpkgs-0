From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.ziglang: init at 0.16.0
Date: Sun, 24 May 2026 23:18:06 +0000
Message-ID: <523812.patch.f90db52e472a@nixpkgs.nixlore.dev>
In-Reply-To: <523812@nixpkgs.nixlore.dev>
References: <523812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523812/commits/f90db52e472a44ff104b4fd3b53a6945ff7797a9
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ziglang/default.nix        | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/ziglang/default.nix

diff --git a/pkgs/development/python-modules/ziglang/default.nix b/pkgs/development/python-modules/ziglang/default.nix
new file mode 100644
index 000000000000..a0b8c163cd85
--- /dev/null
+++ b/pkgs/development/python-modules/ziglang/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ziglang";
+  version = "0.16.0";
+  format = "wheel";
+  __structuredAttrs = true;
+
+  # not sure how to build this from source: https://codeberg.org/ziglang/zig https://codeberg.org/ziglang/zig-pypi
+  src = fetchPypi {
+    inherit pname version format;
+    hash = "sha256-n82nP2K4Ud1ypUtxCtQKIJiW2xTPsTZJ5iGRJDVWNCs=";
+    dist = "py3";
+    python = "py3";
+    platform = "manylinux_2_12_x86_64.manylinux2010_x86_64.musllinux_1_1_x86_64";
+  };
+
+  build-system = [ setuptools ];
+
+  meta = {
+    description = "Zig is a general-purpose programming language and toolchain for maintaining robust, optimal, and reusable software";
+    homepage = "https://ziglang.org/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f26aea5146bf..80b5a5230a33 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23109,6 +23109,8 @@ self: super: with self; {
 
   zict = callPackage ../development/python-modules/zict { };
 
+  ziglang = callPackage ../development/python-modules/ziglang { };
+
   ziggo-mediabox-xl = callPackage ../development/python-modules/ziggo-mediabox-xl { };
 
   zigpy = callPackage ../development/python-modules/zigpy { };
