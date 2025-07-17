From: "sdubey-ks" <sdubey@keepersecurity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.aiortc: init at 1.5.0
Date: Thu, 17 Jul 2025 14:07:45 +0000
Message-ID: <426114.patch.424810ff9021@nixpkgs.nixlore.dev>
In-Reply-To: <426114@nixpkgs.nixlore.dev>
References: <426114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426114/commits/424810ff9021c1a47bdf1ef5e3c09a077a7d60f5
X-GitHub-Login: sdubey-ks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiortc/default.nix         | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiortc/default.nix

diff --git a/pkgs/development/python-modules/aiortc/default.nix b/pkgs/development/python-modules/aiortc/default.nix
new file mode 100644
index 000000000000..cb988395969d
--- /dev/null
+++ b/pkgs/development/python-modules/aiortc/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, pkg-config
+, ffmpeg
+, libvpx
+, libopus
+, srtp
+, av
+, cryptography
+, numpy
+, pyee
+, dnspython
+, netifaces
+, google-crc32c
+, pyopenssl
+, aioice
+, pylibsrtp
+, audioop-lts
+, pythonAtLeast
+}:
+buildPythonPackage rec {
+  pname = "aiortc";
+  version = "1.5.0";
+  pyproject = true;
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-grQTHYT4YuJOHDVQtz94QSzJVUFAoldVd+s/BGdbutI=";
+  };
+  nativeBuildInputs = [ setuptools pkg-config ];
+  buildInputs = [ ffmpeg libvpx libopus srtp ];
+  propagatedBuildInputs = [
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
+  ] ++ lib.optionals (pythonAtLeast "3.13") [
+    audioop-lts
+  ];
+  pythonImportsCheck = [ "aiortc" ];
+  dontCheckRuntimeDeps = true; # Avoid runtime dependency checks that may fail due to missing ffmpeg or other media libraries.
+  meta = {
+    description = "WebRTC and ORTC implementation for Python using asyncio";
+    homepage = "https://github.com/aiortc/aiortc";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sdubey ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0076da91d734..f9c01a6bdcae 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -444,6 +444,8 @@ self: super: with self; {
 
   aiorpcx = callPackage ../development/python-modules/aiorpcx { };
 
+  aiortc = callPackage ../development/python-modules/aiortc { };
+
   aiortm = callPackage ../development/python-modules/aiortm { };
 
   aiortsp = callPackage ../development/python-modules/aiortsp { };
