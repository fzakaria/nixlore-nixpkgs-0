From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.openvino-tokenizers: init at 2026.2.0.0
Date: Wed, 27 May 2026 16:52:40 +0000
Message-ID: <524922.patch.6924c43ffc27@nixpkgs.nixlore.dev>
In-Reply-To: <524922@nixpkgs.nixlore.dev>
References: <524922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524922/commits/6924c43ffc2782e30cca0c6d18f202e10c965a62
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openvino-tokenizers/default.nix           | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/openvino-tokenizers/default.nix

diff --git a/pkgs/development/python-modules/openvino-tokenizers/default.nix b/pkgs/development/python-modules/openvino-tokenizers/default.nix
new file mode 100644
index 000000000000..c180a91308d6
--- /dev/null
+++ b/pkgs/development/python-modules/openvino-tokenizers/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  openvino,
+  openvino-tokenizers-native,
+  python,
+}:
+
+buildPythonPackage {
+  pname = "openvino-tokenizers";
+  inherit (openvino-tokenizers-native) version;
+  pyproject = false;
+
+  src = openvino-tokenizers-native.src;
+
+  dependencies = [ openvino ];
+
+  installPhase = ''
+    runHook preInstall
+
+    target=$out/${python.sitePackages}/openvino_tokenizers
+    mkdir -p $target/lib
+    cp -r python/openvino_tokenizers/. $target/
+
+    # __version__.py ships with a placeholder; py-build-cmake normally rewrites
+    # it at configure time. We're not using py-build-cmake, so substitute here.
+    substituteInPlace $target/__version__.py \
+      --replace-fail '0.0.0.0' '${openvino-tokenizers-native.version}'
+
+    # Place the extension where __init__.py looks for it
+    # (<site-packages>/openvino_tokenizers/lib/libopenvino_tokenizers.so).
+    cp ${openvino-tokenizers-native}/lib/libopenvino_tokenizers.so $target/lib/
+
+    runHook postInstall
+  '';
+
+  pythonImportsCheck = [ "openvino_tokenizers" ];
+
+  meta = {
+    description = "OpenVINO Tokenizers Python API";
+    homepage = "https://github.com/openvinotoolkit/openvino_tokenizers";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jpds ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 49e7df282144..3571f2e25550 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12032,6 +12032,10 @@ self: super: with self; {
     openvino-native = pkgs.openvino.override { python3Packages = self; };
   };
 
+  openvino-tokenizers = callPackage ../development/python-modules/openvino-tokenizers {
+    openvino-tokenizers-native = pkgs.openvino-tokenizers;
+  };
+
   openwebifpy = callPackage ../development/python-modules/openwebifpy { };
 
   openwrt-luci-rpc = callPackage ../development/python-modules/openwrt-luci-rpc { };
