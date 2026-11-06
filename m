From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spec-cleaner: verify and improve spec files for building RPMs
Date: Fri, 06 Nov 2026 17:20:23 +0000
Message-ID: <584095.patch.2c19d0beff7a@nixpkgs.nixlore.dev>
In-Reply-To: <584095@nixpkgs.nixlore.dev>
References: <584095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584095/commits/2c19d0beff7ab3e51125a32e1ce4fdcc668deb43
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT 6.1 Sol
---
 pkgs/by-name/sp/spec-cleaner/package.nix | 50 ++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/sp/spec-cleaner/package.nix

diff --git a/pkgs/by-name/sp/spec-cleaner/package.nix b/pkgs/by-name/sp/spec-cleaner/package.nix
new file mode 100644
index 000000000000..7bfff3d4c12d
--- /dev/null
+++ b/pkgs/by-name/sp/spec-cleaner/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "spec-cleaner";
+  version = "1.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rpm-software-management";
+    repo = "spec-cleaner";
+    tag = "spec-cleaner-${finalAttrs.version}";
+    hash = "sha256-sCFyK6dyOXs3eZshUglSnjyqiH78Ed3ijAFzthSFZ3E=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  postPatch = ''
+    substituteInPlace obs/clean_spec_file obs/format_spec_file \
+      --replace-fail /usr/bin/spec-cleaner "$out/bin/spec-cleaner"
+  '';
+
+  dependencies = [ python3Packages.python-rpm-spec ];
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  # Override upstream coverage and parallel execution options.
+  pytestFlags = [ "-o=addopts=" ];
+
+  disabledTestMarks = [ "webtest" ];
+
+  disabledTests = [
+    # Probes remote HTTPS URLs but is not marked as a webtest upstream.
+    "test_normal_outputs[source_https.spec]"
+  ];
+
+  pythonImportsCheck = [ "spec_cleaner" ];
+
+  meta = {
+    description = "Tool for cleaning RPM spec files according to the openSUSE style guide";
+    homepage = "https://github.com/rpm-software-management/spec-cleaner";
+    changelog = "https://github.com/rpm-software-management/spec-cleaner/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ peti ];
+    mainProgram = "spec-cleaner";
+  };
+})
