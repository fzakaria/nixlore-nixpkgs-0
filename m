From: "DmitriySafiullin" <dmisaf@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] init: jack-client at 0.5.5
Date: Wed, 10 Jun 2026 13:17:28 +0000
Message-ID: <530353.patch.a164881d5e47@nixpkgs.nixlore.dev>
In-Reply-To: <530353@nixpkgs.nixlore.dev>
References: <530353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530353/commits/a164881d5e474d12ae7e1ceeca2fd79cf6065470
X-GitHub-Login: DimseBoms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jack-client/default.nix    | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/jack-client/default.nix

diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
new file mode 100644
index 000000000000..f66027860dc0
--- /dev/null
+++ b/pkgs/development/python-modules/jack-client/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cffi,
+  numpy,
+  pipewire,
+}:
+
+buildPythonPackage rec {
+  pname = "jack-client";
+  version = "0.5.5";
+
+  src = fetchFromGitHub {
+    owner = "spatialaudio";
+    repo = "jackclient-python";
+    rev = version;
+    hash = "sha256-SqDHFUlAtGbT/UJALykPvdP7+5KUlZkMpwYDjq+rU98=";
+  };
+
+  pyproject = true;
+
+  nativeBuildInputs = [
+    setuptools
+    cffi
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    cffi
+    pipewire.jack
+  ];
+
+  # Patch in the absolute path to PipeWire's libjack shim directly so JACK calls are routed to PipeWire.
+  postPatch = ''
+    substituteInPlace src/jack.py \
+      --replace "_libname = _find_library('jack')" "_libname = '${pipewire.jack}/lib/libjack.so'"
+  '';
+
+  meta = {
+    description = "JACK Audio Connection Kit client for Python";
+    homepage = "https://github.com/spatialaudio/jackclient-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f866a105128..e56e71e08da9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7961,6 +7961,8 @@ self: super: with self; {
 
   j2lint = callPackage ../development/python-modules/j2lint { };
 
+  jack-client = callPackage ../development/python-modules/jack-client { };
+
   jaconv = callPackage ../development/python-modules/jaconv { };
 
   jalali-core = callPackage ../development/python-modules/jalali-core { };
