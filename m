From: "Michael Mulqueen" <michael@mulqueen.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pystrich: init at 0.20
Date: Mon, 03 Aug 2026 10:24:03 +0000
Message-ID: <548754.patch.cd3ced13bd39@nixpkgs.nixlore.dev>
In-Reply-To: <548754@nixpkgs.nixlore.dev>
References: <548754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548754/commits/cd3ced13bd393309800adaf8cb45b729b7fbfbd4
X-GitHub-Login: mmulqueen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pystrich/default.nix       | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/pystrich/default.nix

diff --git a/pkgs/development/python-modules/pystrich/default.nix b/pkgs/development/python-modules/pystrich/default.nix
new file mode 100644
index 000000000000..5f8b74cd16db
--- /dev/null
+++ b/pkgs/development/python-modules/pystrich/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pillow,
+  typing-extensions,
+  pytestCheckHook,
+  ezdxf,
+  fonttools,
+  hypothesis,
+  zxing-cpp,
+  dmtx-utils,
+  librsvg,
+  ghostscript,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "pystrich";
+  version = "0.20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mmulqueen";
+    repo = "pyStrich";
+    tag = version;
+    hash = "sha256-08IKFJfcK0I+phUejUY7FHh2a7efR+UKrj+tsKEwSJ4=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    pillow
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    png = [ pillow ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    ezdxf
+    fonttools
+    hypothesis
+    zxing-cpp
+    dmtx-utils
+    librsvg
+    ghostscript
+  ];
+
+  pythonImportsCheck = [ "pystrich" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pure-Python module to generate 1D and 2D barcodes";
+    homepage = "https://github.com/mmulqueen/pyStrich";
+    changelog = "https://github.com/mmulqueen/pyStrich/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    mainProgram = "pystrich";
+    maintainers = with lib.maintainers; [ mmulqueen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac53973c897e..fbc62c22c01a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16284,6 +16284,10 @@ self: super: with self; {
 
   pystray = callPackage ../development/python-modules/pystray { };
 
+  pystrich = callPackage ../development/python-modules/pystrich {
+    inherit (pkgs) ghostscript;
+  };
+
   pysubs2 = callPackage ../development/python-modules/pysubs2 { };
 
   pysuezv2 = callPackage ../development/python-modules/pysuezv2 { };
