From: "sdubey-ks" <sdubey@keepersecurity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.aiortc: init at 1.5.0
Date: Thu, 21 Aug 2025 08:07:57 +0000
Message-ID: <435507.patch.ecf2bdef9ad8@nixpkgs.nixlore.dev>
In-Reply-To: <435507@nixpkgs.nixlore.dev>
References: <435507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435507/commits/ecf2bdef9ad8881e5e94ec2a61e753ad73952c76
X-GitHub-Login: sdubey-ks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiortc/default.nix         | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiortc/default.nix

diff --git a/pkgs/development/python-modules/aiortc/default.nix b/pkgs/development/python-modules/aiortc/default.nix
new file mode 100644
index 000000000000..c49e47010787
--- /dev/null
+++ b/pkgs/development/python-modules/aiortc/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pkg-config,
+  ffmpeg,
+  libvpx,
+  libopus,
+  srtp,
+  av,
+  cryptography,
+  numpy,
+  pyee,
+  dnspython,
+  netifaces,
+  google-crc32c,
+  pyopenssl,
+  aioice,
+  pylibsrtp,
+  audioop-lts,
+  pythonAtLeast,
+}:
+
+buildPythonPackage rec {
+  pname = "aiortc";
+  version = "1.5.0";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-grQTHYT4YuJOHDVQtz94QSzJVUFAoldVd+s/BGdbutI=";
+  };
+
+  build-system = [
+    setuptools
+    pkg-config
+  ];
+  buildInputs = [
+    ffmpeg
+    libvpx
+    libopus
+    srtp
+  ];
+
+  dependencies = [
+    av
+    cryptography
+    numpy
+    pyee
+    dnspython
+    netifaces
+    google-crc32c
+    pyopenssl
+    aioice
+    pylibsrtp
+  ]
+  ++ lib.optionals (pythonAtLeast "3.13") [
+    audioop-lts
+  ];
+
+  pythonImportsCheck = [ "aiortc" ];
+
+  dontCheckRuntimeDeps = true; # Avoid runtime dependency checks that may fail due to missing ffmpeg or other media libraries.
+
+  meta = {
+    description = "WebRTC and ORTC implementation for Python using asyncio";
+    homepage = "https://github.com/aiortc/aiortc";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sdubey-ks ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd8ab51bfa0a..26e5004b18e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -450,6 +450,8 @@ self: super: with self; {
 
   aiorpcx = callPackage ../development/python-modules/aiorpcx { };
 
+  aiortc = callPackage ../development/python-modules/aiortc { };
+
   aiortm = callPackage ../development/python-modules/aiortm { };
 
   aiortsp = callPackage ../development/python-modules/aiortsp { };
