From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.malduck: fix build on python 3.14
Date: Mon, 18 May 2026 14:18:58 +0000
Message-ID: <521601.patch.47138f4e6e35@nixpkgs.nixlore.dev>
In-Reply-To: <521601@nixpkgs.nixlore.dev>
References: <521601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521601/commits/47138f4e6e35bb662b7e7f289ce97a53485bdeec
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/malduck/default.nix    |  6 ++++++
 .../malduck/python-3.14-ctypes-layout.patch            | 10 ++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/python-modules/malduck/python-3.14-ctypes-layout.patch

diff --git a/pkgs/development/python-modules/malduck/default.nix b/pkgs/development/python-modules/malduck/default.nix
index 1da685cd6a6b..058aa0d3a1ff 100644
--- a/pkgs/development/python-modules/malduck/default.nix
+++ b/pkgs/development/python-modules/malduck/default.nix
@@ -9,6 +9,7 @@
   pefile,
   pycryptodomex,
   pyelftools,
+  pythonAtLeast,
   setuptools,
   pytestCheckHook,
   typing-extensions,
@@ -27,6 +28,11 @@ buildPythonPackage rec {
     hash = "sha256-Btx0HxiZWrb0TDpBokQGtBE2EDK0htONe/DwqlPgAd4=";
   };
 
+  patches = lib.optionals (pythonAtLeast "3.14") [
+    # python 3.14 ctypes rejects `_pack_` without `_layout_ = "ms"`.
+    ./python-3.14-ctypes-layout.patch
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/malduck/python-3.14-ctypes-layout.patch b/pkgs/development/python-modules/malduck/python-3.14-ctypes-layout.patch
new file mode 100644
index 000000000000..738c3b4bc9da
--- /dev/null
+++ b/pkgs/development/python-modules/malduck/python-3.14-ctypes-layout.patch
@@ -0,0 +1,10 @@
+--- a/malduck/structure.py
++++ b/malduck/structure.py
+@@ -53,6 +53,7 @@
+             fields.append((field, type_))
+ 
+         class Klass(ctypes.Structure):
++            _layout_ = "ms"
+             _pack_ = self._pack_
+             _fields_ = fields
+ 
