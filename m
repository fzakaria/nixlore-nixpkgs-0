From: "hensoko" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solixble: init at 3.9.0
Date: Sun, 19 Jul 2026 03:13:01 +0000
Message-ID: <543402.patch.116b5eb203c3@nixpkgs.nixlore.dev>
In-Reply-To: <543402@nixpkgs.nixlore.dev>
References: <543402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543402/commits/116b5eb203c39e9e28cead01328177ef4234f92c
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/solixble/default.nix       | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/solixble/default.nix

diff --git a/pkgs/development/python-modules/solixble/default.nix b/pkgs/development/python-modules/solixble/default.nix
new file mode 100644
index 000000000000..efc3a000f72d
--- /dev/null
+++ b/pkgs/development/python-modules/solixble/default.nix
@@ -0,0 +1,32 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  bleak,
+  bleak-retry-connector,
+  cryptography,
+  pycryptodome,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "SolixBLE";
+  version = "3.9.0";
+
+  src = fetchFromGitHub {
+    owner = "flip-dots";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-7tgQHYagJi3ECiW/gQzx+ptx7KHdWyHSXOfk5cnaGOs=";
+  };
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [
+    bleak
+    bleak-retry-connector
+    cryptography
+    pycryptodome
+  ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 115f30770f75..572a3423949f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18970,6 +18970,8 @@ self: super: with self; {
 
   solidpython2 = callPackage ../development/python-modules/solidpython2 { };
 
+  solixble = callPackage ../development/python-modules/solixble { };
+
   solo-python = callPackage ../development/python-modules/solo-python { };
 
   somajo = callPackage ../development/python-modules/somajo { };
