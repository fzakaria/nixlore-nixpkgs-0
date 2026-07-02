From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] user-scanner: init at 1.4.1
Date: Thu, 02 Jul 2026 08:49:55 +0000
Message-ID: <537729.patch.46f01634b5b5@nixpkgs.nixlore.dev>
In-Reply-To: <537729@nixpkgs.nixlore.dev>
References: <537729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537729/commits/46f01634b5b59bc74b3376ae09bc825f60d1068a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Email & Username OSINT suite

https://github.com/kaifcodec/user-scanner
---
 pkgs/by-name/us/user-scanner/package.nix | 49 ++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/us/user-scanner/package.nix

diff --git a/pkgs/by-name/us/user-scanner/package.nix b/pkgs/by-name/us/user-scanner/package.nix
new file mode 100644
index 000000000000..c29183fae954
--- /dev/null
+++ b/pkgs/by-name/us/user-scanner/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "user-scanner";
+  version = "1.4.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kaifcodec";
+    repo = "user-scanner";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SDi13KGqWXgNXdgF5KOpqEcjwbuNv4PU5ahB5UdsbWQ=";
+  };
+
+  build-system = with python3Packages; [ flit-core ];
+
+  dependencies = with python3Packages; [
+    colorama
+    httpx
+    socksio
+  ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  pythonImportsCheck = [ "user_scanner" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Email & Username OSINT suite";
+    homepage = "https://github.com/kaifcodec/user-scanner";
+    changelog = "https://github.com/kaifcodec/user-scanner/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "user-scanner";
+  };
+})
