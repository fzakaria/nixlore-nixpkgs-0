From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinygrad: skip onnx tests on aarch64-linux
Date: Sat, 17 Jan 2026 23:17:04 +0000
Message-ID: <481175.patch.44ed39b1cd9f@nixpkgs.nixlore.dev>
In-Reply-To: <481175@nixpkgs.nixlore.dev>
References: <481175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481175/commits/44ed39b1cd9fcb2e1225503acb7fabb295f11d71
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 56c29e669db5..09028ce8733a 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -264,6 +264,11 @@ buildPythonPackage (finalAttrs: {
     # Files under this directory are not considered as tests by upstream and should be skipped
     "extra/"
   ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # Fatal Python error: Aborted
+    # in ...onnxruntime/capi/_pybind_state.py", line 32 in <module>
+    "test/models/test_onnx.py"
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # urllib.error.URLError: <urlopen error [SSL: CERTIFICATE_VERIFY_FAILED]
     # certificate verify failed: self-signed certificate in certificate chain (_ssl.c:1032)>
