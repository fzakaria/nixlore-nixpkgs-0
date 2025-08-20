From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyebox: init at 1.1.4
Date: Wed, 20 Aug 2025 04:36:15 +0000
Message-ID: <435166.patch.1aab4326935a@nixpkgs.nixlore.dev>
In-Reply-To: <435166@nixpkgs.nixlore.dev>
References: <435166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435166/commits/1aab4326935a4782d954467cecb05b67c161c8ae
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyebox/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyebox/default.nix

diff --git a/pkgs/development/python-modules/pyebox/default.nix b/pkgs/development/python-modules/pyebox/default.nix
new file mode 100644
index 000000000000..c55e49ff53fe
--- /dev/null
+++ b/pkgs/development/python-modules/pyebox/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  async-timeout,
+  beautifulsoup4,
+}:
+
+buildPythonPackage rec {
+  pname = "pyebox";
+  version = "1.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "titilambert";
+    repo = "pyebox";
+    tag = version;
+    hash = "sha256-87u16rJmwdGiUz3DxThCsNXnz0tpH/9i26eyYwSqpDg=";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace-fail "bs4" "beautifulsoup4"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    async-timeout
+    beautifulsoup4
+  ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "pyebox" ];
+
+  meta = {
+    description = "Get your EBox consumption (www.ebox.ca)";
+    homepage = "https://github.com/titilambert/pyebox";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2df3ddcf44b..a52cebd1e4a3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12777,6 +12777,8 @@ self: super: with self; {
 
   pyeapi = callPackage ../development/python-modules/pyeapi { };
 
+  pyebox = callPackage ../development/python-modules/pyebox { };
+
   pyebus = callPackage ../development/python-modules/pyebus { };
 
   pyecharts = callPackage ../development/python-modules/pyecharts { };
