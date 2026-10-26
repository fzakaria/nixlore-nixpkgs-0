From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-libpcap: init at 0.5.4
Date: Mon, 26 Oct 2026 20:20:48 +0000
Message-ID: <579379.patch.6594f80552c0@nixpkgs.nixlore.dev>
In-Reply-To: <579379@nixpkgs.nixlore.dev>
References: <579379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579379/commits/6594f80552c0ca6a206e81e82e0940858254cbfb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cython libpcap

https://github.com/caizhengxin/python-libpcap
---
 .../python-modules/python-libpcap/default.nix | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-libpcap/default.nix

diff --git a/pkgs/development/python-modules/python-libpcap/default.nix b/pkgs/development/python-modules/python-libpcap/default.nix
new file mode 100644
index 000000000000..b8d5d4562f85
--- /dev/null
+++ b/pkgs/development/python-modules/python-libpcap/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  cython,
+  fetchFromGitHub,
+  libpcap,
+  nix-update-script,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-libpcap";
+  version = "0.5.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "caizhengxin";
+    repo = "python-libpcap";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Bml9BYr3VfbKAaHN7OZYLNCNwn+ldE+jrKNzjvdYtMA=";
+  };
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  buildInputs = [ libpcap ];
+
+  pythonImportsCheck = [ "pylibpcap" ];
+
+  # Tests require network access
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cython libpcap";
+    homepage = "https://github.com/caizhengxin/python-libpcap";
+    changelog = "https://github.com/caizhengxin/python-libpcap/blob/${finalAttrs.src.rev}/CHANGELOG.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4fd6a3c9376c..02626b8aac5d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17151,6 +17151,10 @@ self: super: with self; {
 
   python-libnmap = callPackage ../development/python-modules/python-libnmap { };
 
+  python-libpcap = callPackage ../development/python-modules/python-libpcap {
+    inherit (pkgs) libpcap;
+  };
+
   python-linkplay = callPackage ../development/python-modules/python-linkplay { };
 
   python-linux-procfs = callPackage ../development/python-modules/python-linux-procfs { };
