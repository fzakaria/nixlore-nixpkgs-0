From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.theben-conexa-smgw: init at 0.4.2
Date: Wed, 14 Oct 2026 03:06:38 +0000
Message-ID: <573860.patch.77988f8dd65c@nixpkgs.nixlore.dev>
In-Reply-To: <573860@nixpkgs.nixlore.dev>
References: <573860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573860/commits/77988f8dd65cccabbe8ff82d57cafcdad5210e2a
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../theben-conexa-smgw/default.nix            | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/theben-conexa-smgw/default.nix

diff --git a/pkgs/development/python-modules/theben-conexa-smgw/default.nix b/pkgs/development/python-modules/theben-conexa-smgw/default.nix
new file mode 100644
index 000000000000..92f60a51f8a0
--- /dev/null
+++ b/pkgs/development/python-modules/theben-conexa-smgw/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  pythonOlder,
+  hatchling,
+  uv-dynamic-versioning,
+  aiohttp,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "theben-conexa-smgw";
+  version = "0.4.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.14";
+
+  src = fetchFromGitLab {
+    owner = "michael.dluhosch";
+    repo = "theben-conexa-smgw";
+    tag = finalAttrs.version;
+    hash = "sha256-FglrhIpBtcFqlh5/rIXxOuDrvWJZsmYtIXYKFmRc6xw=";
+  };
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [ aiohttp ];
+
+  # Upstream does not provide tests.
+  doCheck = false;
+
+  pythonImportsCheck = [ "theben_conexa_smgw" ];
+
+  meta = {
+    description = "API for Theben Conexa 3.0 Smart Meter Gateway";
+    homepage = "https://gitlab.com/michael.dluhosch/theben-conexa-smgw";
+    changelog = "https://gitlab.com/michael.dluhosch/theben-conexa-smgw/-/tags/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96c82a2753e8..3400e8bd8af2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20723,6 +20723,8 @@ self: super: with self; {
 
   tftpy = callPackage ../development/python-modules/tftpy { };
 
+  theben-conexa-smgw = callPackage ../development/python-modules/theben-conexa-smgw { };
+
   thefuzz = callPackage ../development/python-modules/thefuzz { };
 
   thelogrus = callPackage ../development/python-modules/thelogrus { };
