From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-gc100: init at 1.0.3a0
Date: Sat, 16 Aug 2025 05:51:41 +0000
Message-ID: <434149.patch.2742235f4f9b@nixpkgs.nixlore.dev>
In-Reply-To: <434149@nixpkgs.nixlore.dev>
References: <434149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434149/commits/2742235f4f9b1a2d1391ae43f80fd1120b58adbb
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-gc100/default.nix   | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-gc100/default.nix

diff --git a/pkgs/development/python-modules/python-gc100/default.nix b/pkgs/development/python-modules/python-gc100/default.nix
new file mode 100644
index 000000000000..d114cf48fd1f
--- /dev/null
+++ b/pkgs/development/python-modules/python-gc100/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "python-gc100";
+  version = "1.0.3a0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-thuAmJUczTpKy/yZuVqGY3K3fyimw2PW/rGiyi7bwC4=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "gc100" ];
+
+  meta = {
+    description = "Python-based socket client for Global Cache GC100 digital I/O interface";
+    homepage = "https://github.com/davegravy/python-gc100";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74ca9d727350..1839a4c7e713 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14643,6 +14643,8 @@ self: super: with self; {
 
   python-gammu = callPackage ../development/python-modules/python-gammu { };
 
+  python-gc100 = callPackage ../development/python-modules/python-gc100 { };
+
   python-gitlab = callPackage ../development/python-modules/python-gitlab { };
 
   python-glanceclient = callPackage ../development/python-modules/python-glanceclient { };
