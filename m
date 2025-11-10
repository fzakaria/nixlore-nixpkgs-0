From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] py-markdown-table: init at 1.3.0
Date: Mon, 10 Nov 2025 20:01:12 +0000
Message-ID: <460459.patch.2da043b95f41@nixpkgs.nixlore.dev>
In-Reply-To: <460459@nixpkgs.nixlore.dev>
References: <460459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460459/commits/2da043b95f41bbd9385c45cedf29461b89d2a845
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../py-markdown-table/default.nix             | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-markdown-table/default.nix

diff --git a/pkgs/development/python-modules/py-markdown-table/default.nix b/pkgs/development/python-modules/py-markdown-table/default.nix
new file mode 100644
index 000000000000..33200d84320f
--- /dev/null
+++ b/pkgs/development/python-modules/py-markdown-table/default.nix
@@ -0,0 +1,29 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "py-markdown-table";
+  version = "1.3.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hvalev";
+    repo = "py-markdown-table";
+    tag = "v${version}";
+    hash = "sha256-BZDyBDW6Ok9WUb5FEAevVqkYM1S12pvkUCGbZ0XxxV4=";
+  };
+
+  build-system = [ poetry-core ];
+
+  meta = {
+    description = "Tiny python library with zero dependencies which generates formatted multiline tables in markdown";
+    homepage = "https://github.com/hvalev/py-markdown-table";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jmbaur ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 307eb953d369..e9e04e098eb6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12732,6 +12732,8 @@ self: super: with self; {
 
   py-madvr2 = callPackage ../development/python-modules/py-madvr2 { };
 
+  py-markdown-table = callPackage ../development/python-modules/py-markdown-table { };
+
   py-melissa-climate = callPackage ../development/python-modules/py-melissa-climate { };
 
   py-multiaddr = callPackage ../development/python-modules/py-multiaddr { };
