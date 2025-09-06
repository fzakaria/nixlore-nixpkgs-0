From: "Jakob Getz" <jakob@getz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.colorize-pinyin: init at 2.1.1
Date: Sat, 06 Sep 2025 15:11:06 +0000
Message-ID: <440688.patch.df39ffcf5ca3@nixpkgs.nixlore.dev>
In-Reply-To: <440688@nixpkgs.nixlore.dev>
References: <440688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440688/commits/df39ffcf5ca352ab70c475ddee62525474b3cc09
X-GitHub-Login: jakobgetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colorize-pinyin/default.nix               | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/colorize-pinyin/default.nix

diff --git a/pkgs/development/python-modules/colorize-pinyin/default.nix b/pkgs/development/python-modules/colorize-pinyin/default.nix
new file mode 100644
index 000000000000..773169e176b0
--- /dev/null
+++ b/pkgs/development/python-modules/colorize-pinyin/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "colorize-pinyin";
+  version = "2.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "colorize_pinyin";
+    inherit version;
+    hash = "sha256-0qqa2uUOqaLVkEJxDugwtQIKF8Ba5cRVeGww4oS+j7k=";
+  };
+
+  build-system = [ setuptools ];
+
+  meta = {
+    description = "Search for chinese pinyin and wrap it with HTML";
+    homepage = "https://pypi.org/project/colorize-pinyin/";
+    license = lib.licenses.wtfpl;
+    maintainers = with lib.maintainers; [ jakobgetz ];
+    mainProgram = "colorize_pinyin";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 868696153ff8..afd9276e098b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2849,6 +2849,8 @@ self: super: with self; {
 
   colorful = callPackage ../development/python-modules/colorful { };
 
+  colorize-pinyin = callPackage ../development/python-modules/colorize-pinyin { };
+
   colorlog = callPackage ../development/python-modules/colorlog { };
 
   colorlover = callPackage ../development/python-modules/colorlover { };
