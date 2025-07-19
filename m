From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.iperf3: init at 0.1.11
Date: Sat, 19 Jul 2025 04:12:01 +0000
Message-ID: <426571.patch.ab3c1690d0b5@nixpkgs.nixlore.dev>
In-Reply-To: <426571@nixpkgs.nixlore.dev>
References: <426571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426571/commits/ab3c1690d0b519a24ac54b309b4319f9931a5a11
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/iperf3/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/iperf3/default.nix

diff --git a/pkgs/development/python-modules/iperf3/default.nix b/pkgs/development/python-modules/iperf3/default.nix
new file mode 100644
index 000000000000..d472ab98399f
--- /dev/null
+++ b/pkgs/development/python-modules/iperf3/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  iperf3,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "iperf3";
+  version = "0.1.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "thiezn";
+    repo = "iperf3-python";
+    tag = "v${version}";
+    hash = "sha256-kcEgG9lkYUqFtTgrGZdEQ0AHsx3yQIMFOG4A7d4mAnE=";
+  };
+
+  build-system = [ setuptools ];
+
+  # Tests require iperf3 client and server setup
+  doCheck = false;
+
+  pythonImportsCheck = [ "iperf3" ];
+
+  meta = {
+    description = "Python wrapper around iperf3";
+    homepage = "https://github.com/thiezn/iperf3-python";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d231cd21957d..41de2f17a70e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7074,6 +7074,8 @@ self: super: with self; {
 
   ipdb = callPackage ../development/python-modules/ipdb { };
 
+  iperf3 = callPackage ../development/python-modules/iperf3 { };
+
   ipfshttpclient = callPackage ../development/python-modules/ipfshttpclient { };
 
   iplotx = callPackage ../development/python-modules/iplotx { };
