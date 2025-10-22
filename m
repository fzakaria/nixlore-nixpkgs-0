From: =?utf-8?q?Gunnar_=C3=9E=C3=B3r_Magn=C3=BAsson?= <gunnar@magnusson.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.asterix-decoder: init at 0.7.9
Date: Wed, 22 Oct 2025 09:16:42 +0000
Message-ID: <454494.patch.e32337e6fee8@nixpkgs.nixlore.dev>
In-Reply-To: <454494@nixpkgs.nixlore.dev>
References: <454494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454494/commits/e32337e6fee86bddbda8f325fd60e6edb50002a4
X-GitHub-Login: gunnihinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../asterix-decoder/default.nix               | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/asterix-decoder/default.nix

diff --git a/pkgs/development/python-modules/asterix-decoder/default.nix b/pkgs/development/python-modules/asterix-decoder/default.nix
new file mode 100644
index 000000000000..8053cfcc34f8
--- /dev/null
+++ b/pkgs/development/python-modules/asterix-decoder/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  expat,
+}:
+
+buildPythonPackage rec {
+  pname = "asterix_decoder";
+  version = "0.7.9";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-BN/jQVZO5xlx9wfCVUirkDoSuHZY3WJDHkHQm1SrVwM=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ expat ];
+
+  meta = {
+    description = "ASTERIX decoder in Python";
+    license = lib.licenses.gpl2Only;
+    homepage = "https://github.com/CroatiaControlLtd/asterix";
+    maintainers = with lib.maintainers; [ gthm ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 017813143dcd..835768d2f5b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -986,6 +986,8 @@ self: super: with self; {
 
   asterisk-mbox = callPackage ../development/python-modules/asterisk-mbox { };
 
+  asterix-decoder = callPackage ../development/python-modules/asterix-decoder { };
+
   asteroid-filterbanks = callPackage ../development/python-modules/asteroid-filterbanks { };
 
   asteval = callPackage ../development/python-modules/asteval { };
