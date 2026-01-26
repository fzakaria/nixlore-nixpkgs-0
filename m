From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.logurich: init at 0.7.1
Date: Mon, 26 Jan 2026 08:35:23 +0000
Message-ID: <483905.patch.939077b9d793@nixpkgs.nixlore.dev>
In-Reply-To: <483905@nixpkgs.nixlore.dev>
References: <483905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483905/commits/939077b9d793a34d7e067f538362b1ed122ca52b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logger that combine loguru and rich

https://github.com/PakitoSec/logurich
---
 .../python-modules/logurich/default.nix       | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/logurich/default.nix

diff --git a/pkgs/development/python-modules/logurich/default.nix b/pkgs/development/python-modules/logurich/default.nix
new file mode 100644
index 000000000000..98f7b34876a0
--- /dev/null
+++ b/pkgs/development/python-modules/logurich/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  click,
+  fetchFromGitHub,
+  loguru,
+  pytestCheckHook,
+  rich,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "logurich";
+  version = "0.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PakitoSec";
+    repo = "logurich";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+Ez1tS/kDguq8mQImiu2/h64YsBCTVv4b4sT/tJaD7E=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.20,<0.10.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    loguru
+    rich
+  ];
+
+  optional-dependencies = {
+    click = [
+      click
+    ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "logurich" ];
+
+  meta = {
+    description = "Logger that combine loguru and rich";
+    homepage = "https://github.com/PakitoSec/logurich";
+    changelog = "https://github.com/PakitoSec/logurich/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da84d3a7976f..db9486622984 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9122,6 +9122,8 @@ self: super: with self; {
 
   logster = callPackage ../development/python-modules/logster { };
 
+  logurich = callPackage ../development/python-modules/logurich { };
+
   loguru = callPackage ../development/python-modules/loguru { };
 
   loguru-logging-intercept = callPackage ../development/python-modules/loguru-logging-intercept { };
