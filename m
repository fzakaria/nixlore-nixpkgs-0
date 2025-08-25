From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lw12: init at 0.9.2
Date: Mon, 25 Aug 2025 02:57:39 +0000
Message-ID: <436652.patch.d6d8658bc72b@nixpkgs.nixlore.dev>
In-Reply-To: <436652@nixpkgs.nixlore.dev>
References: <436652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436652/commits/d6d8658bc72b5dd3378016c8e696000597a4cf96
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lw12/default.nix           | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/lw12/default.nix

diff --git a/pkgs/development/python-modules/lw12/default.nix b/pkgs/development/python-modules/lw12/default.nix
new file mode 100644
index 000000000000..a679fb1b1bde
--- /dev/null
+++ b/pkgs/development/python-modules/lw12/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "lw12";
+  version = "0.9.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jaypikay";
+    repo = "python-lw12";
+    tag = "v${version}";
+    hash = "sha256-6zZolUfs1SzCH0DT2YYuP4eXt8Hxv+TYIDgLnR51MAQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  # Tests require hardware access
+  doCheck = false;
+
+  meta = {
+    description = "Library to control the Lagute LW-12 WiFi LED controller";
+    homepage = "https://github.com/jaypikay/python-lw12";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e8e93b25913..6374e0f742b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8763,6 +8763,8 @@ self: super: with self; {
 
   luxtronik = callPackage ../development/python-modules/luxtronik { };
 
+  lw12 = callPackage ../development/python-modules/lw12 { };
+
   lxmf = callPackage ../development/python-modules/lxmf { };
 
   lxml = callPackage ../development/python-modules/lxml { inherit (pkgs) libxml2 libxslt zlib; };
