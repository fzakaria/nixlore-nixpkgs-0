From: =?utf-8?q?C=C3=A9sar_Gonz=C3=A1lez_Gir=C3=B3n?= <ipog71@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.just-playback: init at 0.1.8
Date: Tue, 07 Apr 2026 23:46:37 +0000
Message-ID: <507762.patch.87748dcf3def@nixpkgs.nixlore.dev>
In-Reply-To: <507762@nixpkgs.nixlore.dev>
References: <507762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507762/commits/87748dcf3def2ae478ba8a2c5e23d0249855b89b
X-GitHub-Login: Gambled23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/just-playback/default.nix  | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/just-playback/default.nix

diff --git a/pkgs/development/python-modules/just-playback/default.nix b/pkgs/development/python-modules/just-playback/default.nix
new file mode 100644
index 000000000000..93a397e5a9c4
--- /dev/null
+++ b/pkgs/development/python-modules/just-playback/default.nix
@@ -0,0 +1,35 @@
+{
+  buildPythonPackage,
+  fetchurl,
+  cffi,
+  lib,
+  pydub,
+  setuptools,
+  tinytag,
+}:
+
+buildPythonPackage rec {
+  pname = "just-playback";
+  version = "0.1.8";
+  pyproject = true;
+
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/a4/2d/19ffa29233196f146dd98ffcfd3751b81e43efdd6274f5fac0bdd245038d/just_playback-0.1.8.tar.gz";
+    sha256 = "sha256-5ZdHSfEPque7drPx43eaE2knWrF52HWdrifp8ptBA1A=";
+  };
+
+  nativeBuildInputs = [ setuptools cffi ];
+
+  propagatedBuildInputs = [
+    cffi
+    tinytag
+    pydub
+  ];
+
+  meta = {
+    description = "A small library for playing audio files in python, with essential playback functionality.";
+    homepage = "https://github.com/cheofusi/just_playback";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
\ No newline at end of file
