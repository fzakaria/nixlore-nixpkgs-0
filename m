From: "Isaac Karrer" <isaac.karrer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pymarc: init at 5.4.1
Date: Thu, 05 Nov 2026 19:14:28 +0000
Message-ID: <583748.patch.7d845f900b55@nixpkgs.nixlore.dev>
In-Reply-To: <583748@nixpkgs.nixlore.dev>
References: <583748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583748/commits/7d845f900b550e172beefacb65cd859db3029d58
X-GitHub-Login: imkarrer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-5
---
 .../python-modules/pymarc/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymarc/default.nix

diff --git a/pkgs/development/python-modules/pymarc/default.nix b/pkgs/development/python-modules/pymarc/default.nix
new file mode 100644
index 000000000000..bef4a367ae4a
--- /dev/null
+++ b/pkgs/development/python-modules/pymarc/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  hatchling,
+  nix-update-script,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pymarc";
+  version = "5.4.1";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "pymarc";
+    repo = "pymarc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rvH4znlopFCnRSuClu6MqXG/KSyk2D/Uooqou+dbXl4=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pymarc" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Read, write and modify MARC bibliographic data";
+    homepage = "https://gitlab.com/pymarc/pymarc";
+    changelog = "https://gitlab.com/pymarc/pymarc/-/releases/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ imkarrer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6bb67cf02abc..d2da9158e75d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15619,6 +15619,8 @@ self: super: with self; {
 
   pymap3d = callPackage ../development/python-modules/pymap3d { };
 
+  pymarc = callPackage ../development/python-modules/pymarc { };
+
   pymarshal = callPackage ../development/python-modules/pymarshal { };
 
   pymata-express = callPackage ../development/python-modules/pymata-express { };
