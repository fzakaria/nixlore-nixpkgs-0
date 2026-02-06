From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python3Packages.samplerate: fix numpy 2.4 compat
Date: Fri, 06 Feb 2026 16:13:48 +0000
Message-ID: <487673.patch.60d95815b960@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/60d95815b9600c51f5607b9750715e79dd570a1e
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/samplerate/default.nix           |  5 +++++
 .../samplerate/numpy-2.4-compat.patch               | 13 +++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/python-modules/samplerate/numpy-2.4-compat.patch

diff --git a/pkgs/development/python-modules/samplerate/default.nix b/pkgs/development/python-modules/samplerate/default.nix
index 06db20871e6a..5c2eb0e33e6e 100644
--- a/pkgs/development/python-modules/samplerate/default.nix
+++ b/pkgs/development/python-modules/samplerate/default.nix
@@ -32,6 +32,11 @@ buildPythonPackage rec {
     hash = "sha256-7FAdIqsYCapmEAYiAuoS5m/jFExXZX3hn3kwxn9NWEc=";
   };
 
+  patches = [
+    # https://github.com/tuxu/python-samplerate/pull/33
+    ./numpy-2.4-compat.patch
+  ];
+
   postPatch = ''
     # unvendor pybind11, libsamplerate
     rm -r external
diff --git a/pkgs/development/python-modules/samplerate/numpy-2.4-compat.patch b/pkgs/development/python-modules/samplerate/numpy-2.4-compat.patch
new file mode 100644
index 000000000000..6e980aa31ba9
--- /dev/null
+++ b/pkgs/development/python-modules/samplerate/numpy-2.4-compat.patch
@@ -0,0 +1,13 @@
+diff --git a/tests/test_api.py b/tests/test_api.py
+index 1fef8de..f5b8fac 100644
+--- a/tests/test_api.py
++++ b/tests/test_api.py
+@@ -48,7 +48,7 @@ def test_simple(data, converter_type, ratio=2.0):
+ def test_process(data, converter_type, ratio=2.0):
+     num_channels, input_data = data
+     src = samplerate.Resampler(converter_type, num_channels)
+-    src.process(input_data, ratio)
++    src.process(input_data.copy(), ratio)
+ 
+ 
+ def test_match(data, converter_type, ratio=2.0):
