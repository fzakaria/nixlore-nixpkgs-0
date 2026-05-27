From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.openvino-genai: init at 2026.2.0.0
Date: Wed, 27 May 2026 16:52:42 +0000
Message-ID: <524922.patch.174d70e22bc5@nixpkgs.nixlore.dev>
In-Reply-To: <524922@nixpkgs.nixlore.dev>
References: <524922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524922/commits/174d70e22bc58071d843bcad86ae284227713972
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openvino-genai/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/openvino-genai/default.nix

diff --git a/pkgs/development/python-modules/openvino-genai/default.nix b/pkgs/development/python-modules/openvino-genai/default.nix
new file mode 100644
index 000000000000..c509ecc4db9f
--- /dev/null
+++ b/pkgs/development/python-modules/openvino-genai/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  openvino-genai-native,
+  numpy,
+  openvino-tokenizers,
+  python,
+}:
+
+buildPythonPackage {
+  pname = "openvino-genai";
+  inherit (openvino-genai-native) version;
+  pyproject = false;
+
+  src = openvino-genai-native.python;
+
+  dependencies = [
+    numpy
+    # openvino-genai loads tokenizers via py::module_::import("openvino_tokenizers")
+    # at runtime, so the Python wrapper must be available on the import path.
+    openvino-tokenizers
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/${python.sitePackages}
+    cp -R * $out/${python.sitePackages}/
+
+    runHook postInstall
+  '';
+
+  pythonImportsCheck = [ "openvino_genai" ];
+
+  meta = {
+    description = "OpenVINO GenAI Python API";
+    homepage = "https://github.com/openvinotoolkit/openvino.genai";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jpds ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3571f2e25550..8f866a105128 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12032,6 +12032,10 @@ self: super: with self; {
     openvino-native = pkgs.openvino.override { python3Packages = self; };
   };
 
+  openvino-genai = callPackage ../development/python-modules/openvino-genai {
+    openvino-genai-native = pkgs.openvino-genai.override { python3Packages = self; };
+  };
+
   openvino-tokenizers = callPackage ../development/python-modules/openvino-tokenizers {
     openvino-tokenizers-native = pkgs.openvino-tokenizers;
   };
