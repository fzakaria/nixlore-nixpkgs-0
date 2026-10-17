From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.calendaring-config: init at 0.5.0
Date: Sat, 17 Oct 2026 02:44:48 +0000
Message-ID: <575096.patch.5acdf2959659@nixpkgs.nixlore.dev>
In-Reply-To: <575096@nixpkgs.nixlore.dev>
References: <575096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575096/commits/5acdf2959659e45976ed642c2fe8c67155f5f2fe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../calendaring-config/default.nix            | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/calendaring-config/default.nix

diff --git a/pkgs/development/python-modules/calendaring-config/default.nix b/pkgs/development/python-modules/calendaring-config/default.nix
new file mode 100644
index 000000000000..7163d4118fde
--- /dev/null
+++ b/pkgs/development/python-modules/calendaring-config/default.nix
@@ -0,0 +1,56 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  lib,
+  keyring,
+  pytestCheckHook,
+  pyyaml,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "calendaring-config";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pycalendar";
+    repo = "calendaring-config";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZGMqkgJ5K5OYdGf7AsNP3tPjFS4JbruNlFlPvjvNrRI=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    pyyaml
+  ];
+
+  optional-dependencies = {
+    keyring = [ keyring ];
+  };
+
+  pythonImportsCheck = [ "calendaring_config" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  meta = {
+    changelog = "https://github.com/PyCalendar/calendaring-config/blob/${finalAttrs.src.tag}/docs/changelog.rst";
+    description = "Shared configuration file of caldav, calendaring and calendaring-jmap: format, discovery and credentials";
+    homepage = "https://github.com/pycalendar/calendaring-config";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        gpl3Plus
+      ];
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d84e3f631310..cdb810084c24 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2869,6 +2869,8 @@ self: super: with self; {
 
   caldav = callPackage ../development/python-modules/caldav { };
 
+  calendaring-config = callPackage ../development/python-modules/calendaring-config { };
+
   callee = callPackage ../development/python-modules/callee { };
 
   calmjs = callPackage ../development/python-modules/calmjs { };
