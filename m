From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.ta-lib: init at 0.8.3
Date: Thu, 09 Jul 2026 18:39:03 +0000
Message-ID: <540082.patch.b2d512c6bc35@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082/commits/b2d512c6bc351a2bd3f9bf2529875020a40cec2b
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ta-lib/default.nix         | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/ta-lib/default.nix

diff --git a/pkgs/development/python-modules/ta-lib/default.nix b/pkgs/development/python-modules/ta-lib/default.nix
new file mode 100644
index 000000000000..eb81a6031a3d
--- /dev/null
+++ b/pkgs/development/python-modules/ta-lib/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  cython,
+  numpy,
+  ta-lib,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ta-lib";
+  version = "0.8.3";
+  src = fetchFromGitHub {
+    owner = "TA-Lib";
+    repo = "ta-lib-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zZeI1jMke5T32bwRfRUPZL7r9AgDzOsSnXX+SbmkGzQ=";
+  };
+  pyproject = true;
+  build-system = [
+    setuptools
+    cython
+    numpy
+  ];
+  dependencies = [ numpy ];
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail ', "cmake"]' ']'
+  '';
+  dontConfigure = true; # use already built `ta-lib` to remove `cmake`: https://github.com/TA-Lib/ta-lib-python/blob/b273aa93a97cd027c7b6dc26e50f689400e06667/setup.py#L129
+  env = {
+    # https://github.com/TA-Lib/ta-lib-python/pull/772
+    TA_INCLUDE_PATH = "${ta-lib}/include";
+    TA_LIBRARY_PATH = "${ta-lib}/lib";
+  };
+  buildInputs = [ ta-lib ];
+  meta = {
+    description = "Python wrapper for TA-Lib";
+    homepage = "https://ta-lib.github.io/ta-lib-python/";
+    changelog = "https://github.com/TA-Lib/ta-lib-python/blob/${finalAttrs.src.rev}/CHANGELOG";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ n0099 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d150ec7812fe..695777cbabf0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20761,6 +20761,8 @@ self: super: with self; {
 
   t61codec = callPackage ../development/python-modules/t61codec { };
 
+  ta-lib = callPackage ../development/python-modules/ta-lib { inherit (pkgs) ta-lib; };
+
   tabcmd = callPackage ../development/python-modules/tabcmd { };
 
   tableaudocumentapi = callPackage ../development/python-modules/tableaudocumentapi { };
