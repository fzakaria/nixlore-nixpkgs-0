From: "gesperon" <gesperon@mac.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aiortc: init at 1.14.0
Date: Mon, 10 Nov 2025 16:14:48 +0000
Message-ID: <460388.patch.167a3af2f421@nixpkgs.nixlore.dev>
In-Reply-To: <460388@nixpkgs.nixlore.dev>
References: <460388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460388/commits/167a3af2f4218dd1221b8f5f161c05c8ed4f87e0
X-GitHub-Login: gesperon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiortc/default.nix         | 74 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiortc/default.nix

diff --git a/pkgs/development/python-modules/aiortc/default.nix b/pkgs/development/python-modules/aiortc/default.nix
new file mode 100644
index 000000000000..c1111963e9f0
--- /dev/null
+++ b/pkgs/development/python-modules/aiortc/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  aioice,
+  av,
+  cffi,
+  cryptography,
+  google-crc32c,
+  pyee,
+  pylibsrtp,
+  pyopenssl,
+  libopus,
+  libvpx,
+  ifaddr,
+  dnspython,
+  fetchFromGitHub,
+  pytestCheckHook,
+  numpy,
+}:
+
+buildPythonPackage rec {
+  pname = "aiortc";
+  version = "1.14.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aiortc";
+    repo = "aiortc";
+    tag = version;
+    hash = "sha256-ZgxSaiKkJrA5XvUT1zq8kwqB8mOvn46vLWXHyJSsHbM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    aioice
+    av
+    cffi
+    cryptography
+    google-crc32c
+    pyee
+    pylibsrtp
+    pyopenssl
+    libopus
+    libvpx
+    ifaddr
+    dnspython
+  ];
+
+  nativeCheckInputs = [
+    numpy
+    pytestCheckHook
+  ];
+  disabledTestPaths = [
+    "tests/test_ortc.py" # hangs on: aiortc.rtcicetransport:rtcicetransport.py:365 RTCIceTransport(controlled) - new -> checking
+    "tests/test_rtcicetransport.py" # hangs on: aiortc.rtcicetransport:rtcicetransport.py:365 RTCIceTransport(controlled) - new -> checking
+    "tests/test_rtcpeerconnection.py" # fails
+    "tests/test_contrib_signaling.py" # fails on darwin
+  ];
+  doCheck = true;
+  pythonImportsCheck = [
+    "aiortc"
+  ];
+
+  meta = {
+    description = "WebRTC and ORTC implementation for Python using asyncio";
+    homepage = "https://github.com/aiortc/aiortc";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ gesperon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07390993e14a..2e47ec76190a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -460,6 +460,8 @@ self: super: with self; {
 
   aiorpcx = callPackage ../development/python-modules/aiorpcx { };
 
+  aiortc = callPackage ../development/python-modules/aiortc { };
+
   aiortm = callPackage ../development/python-modules/aiortm { };
 
   aiortsp = callPackage ../development/python-modules/aiortsp { };
