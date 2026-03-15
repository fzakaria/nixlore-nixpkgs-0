From: =?utf-8?q?Murphy_S=C3=BCnnenwold?= <git@murphy.science>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mapillary_tools: init at 0.14.7
Date: Sun, 15 Mar 2026 17:13:01 +0000
Message-ID: <500152.patch.be6b6f385621@nixpkgs.nixlore.dev>
In-Reply-To: <500152@nixpkgs.nixlore.dev>
References: <500152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500152/commits/be6b6f385621514f98af347f81946e7a724f54fe
X-GitHub-Login: StrangeGirlMurph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapillary_tools/package.nix | 60 +++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ma/mapillary_tools/package.nix

diff --git a/pkgs/by-name/ma/mapillary_tools/package.nix b/pkgs/by-name/ma/mapillary_tools/package.nix
new file mode 100644
index 000000000000..d738b76c7a5f
--- /dev/null
+++ b/pkgs/by-name/ma/mapillary_tools/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "mapillary-tools";
+  version = "0.14.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mapillary";
+    repo = "mapillary_tools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-V9Ear1yYy+yf0pdICDylBAA+hCz9aWDuPuIqRV4qEUQ=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "jsonschema"
+  ];
+
+  dependencies = with python3Packages; [
+    appdirs
+    construct
+    exifread
+    gpxpy
+    humanize
+    jsonschema
+    piexif
+    pynmea2
+    pysocks
+    requests
+    tqdm
+    typing-extensions
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pillow
+  ];
+
+  pythonImportsCheck = [ "mapillary_tools" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command line tool for processing and uploading Mapillary imagery";
+    homepage = "https://github.com/mapillary/mapillary_tools";
+    downloadPage = "https://github.com/mapillary/mapillary_tools/releases/";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ StrangeGirlMurph ];
+    mainProgram = "mapillary_tools";
+  };
+})
