From: =?utf-8?q?Ruben_B=C3=B8rseth?= <rubbr@sundhedsdata.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.refgen-detector: init at 3.0.7
Date: Thu, 17 Sep 2026 13:49:15 +0000
Message-ID: <564215.patch.dce99dc62f94@nixpkgs.nixlore.dev>
In-Reply-To: <564215@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215/commits/dce99dc62f94a81ee5033879824b65bc2c925398
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../refgen-detector/default.nix               | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/refgen-detector/default.nix

diff --git a/pkgs/development/python-modules/refgen-detector/default.nix b/pkgs/development/python-modules/refgen-detector/default.nix
new file mode 100644
index 000000000000..37cee1c891b5
--- /dev/null
+++ b/pkgs/development/python-modules/refgen-detector/default.nix
@@ -0,0 +1,70 @@
+{
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  pysam,
+  pandas,
+  rich,
+  dnspython,
+  msgpack,
+  psutil,
+  python,
+  lib,
+  xz,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "refgenDetector";
+  version = "3.0.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "EGA-archive";
+    repo = "refgenDetector";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W4mywVm+iF5yaaWI6Liv1ilz5ZhBoI6PqWckcbe1NjI=";
+  };
+
+  nativeBuildInputs = [ xz ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail '3.0.6' '${finalAttrs.version}'
+    rm -rf bin dist build *.egg-info
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pysam
+    pandas
+    rich
+    dnspython
+    msgpack
+    psutil
+  ];
+
+  postInstall = ''
+    mkdir -p $out/${python.sitePackages}/refgenDetector/msgpacks
+    for f in src/refgenDetector/github_msgpacks/*.xz; do
+      echo "unpacking $f"
+      xz -dc "$f" > "$out/${python.sitePackages}/refgenDetector/msgpacks/$(basename "$f" .xz)"
+    done
+  '';
+
+  pythonImportsCheck = [ "refgenDetector" ];
+
+  dontVersionCheck = true;
+
+  doInstallCheck = true;
+
+  meta = {
+    homepage = "https://github.com/EGA-archive/refgenDetector";
+    license = lib.licenses.gpl3Only;
+    description = "Package that infers the reference genome assembly used to generate alignment and VCF files";
+    maintainers = with lib.maintainers; [ rub-br ];
+    mainProgram = "refgenDetector";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 94b4a3f1a5b7..fcfcd90dffbc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17924,6 +17924,8 @@ self: super: with self; {
 
   refery = callPackage ../development/python-modules/refery { };
 
+  refgen-detector = callPackage ../development/python-modules/refgen-detector { };
+
   reflex = callPackage ../development/python-modules/reflex { };
 
   reflex-chakra = callPackage ../development/python-modules/reflex-chakra { };
