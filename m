From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.jmap-email: init at 0.3.0
Date: Sat, 03 Oct 2026 09:52:40 +0000
Message-ID: <569727.patch.e4187c3213cc@nixpkgs.nixlore.dev>
In-Reply-To: <569727@nixpkgs.nixlore.dev>
References: <569727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569727/commits/e4187c3213cca1b9abfc7097e0beb0d44dc55f9c
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jmap-email/default.nix     | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/jmap-email/default.nix

diff --git a/pkgs/development/python-modules/jmap-email/default.nix b/pkgs/development/python-modules/jmap-email/default.nix
new file mode 100644
index 000000000000..949ea914a16e
--- /dev/null
+++ b/pkgs/development/python-modules/jmap-email/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  idna,
+  pytestCheckHook,
+  hypothesis,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "jmap-email";
+  version = "0.3.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "suitenumerique";
+    repo = "messages";
+    tag = "${finalAttrs.pname}-${finalAttrs.version}";
+    hash = "sha256-vgctyIDTsxrBMwiTFduyX0W+K2Y7cHODsvub5dovld4=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src/jmap-email";
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    idna
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    hypothesis
+  ];
+
+  pythonImportsCheck = [
+    "jmap_email"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^${finalAttrs.pname}-(.*)" ];
+  };
+
+  meta = {
+    description = "Strict-JMAP RFC 8621 Email object library for Python";
+    homepage = "https://github.com/suitenumerique/messages";
+    changelog = "https://github.com/suitenumerique/messages/blob/${finalAttrs.src.tag}/src/jmap-email/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 027271760367..3baf8d54c89d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8822,6 +8822,8 @@ self: super: with self; {
 
   jiwer = callPackage ../development/python-modules/jiwer { };
 
+  jmap-email = callPackage ../development/python-modules/jmap-email { };
+
   jmespath = callPackage ../development/python-modules/jmespath { };
 
   jmp = callPackage ../development/python-modules/jmp { };
