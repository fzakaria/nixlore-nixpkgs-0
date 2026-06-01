From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blinter: init at 1.0.112
Date: Mon, 01 Jun 2026 06:19:11 +0000
Message-ID: <526634.patch.f68a434267e9@nixpkgs.nixlore.dev>
In-Reply-To: <526634@nixpkgs.nixlore.dev>
References: <526634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526634/commits/f68a434267e9476e60840ae9b4e8f589b36a6f65
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blinter/package.nix | 51 +++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/bl/blinter/package.nix

diff --git a/pkgs/by-name/bl/blinter/package.nix b/pkgs/by-name/bl/blinter/package.nix
new file mode 100644
index 000000000000..8eefa200ba38
--- /dev/null
+++ b/pkgs/by-name/bl/blinter/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "blinter";
+  version = "1.0.112";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tboy1337";
+    repo = "Blinter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qWcNhHv9GuFBZXJ4BDgqEXVUUypK2qV5iS2ijdpHTJE=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+    python3Packages.wheel
+  ];
+
+  dependencies = with python3Packages; [
+    charset-normalizer
+  ];
+
+  pythonImportsCheck = [
+    "blinter"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Linter for Windows batch files";
+    homepage = "https://github.com/tboy1337/Blinter";
+    changelog = "https://github.com/tboy1337/Blinter/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      agpl3Only
+      agpl3Plus
+    ];
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "blinter";
+  };
+})
