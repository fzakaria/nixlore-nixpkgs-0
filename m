From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bofhound: init at 0.5.1
Date: Tue, 08 Dec 2026 18:12:57 +0000
Message-ID: <599517.patch.64e9a9ebec06@nixpkgs.nixlore.dev>
In-Reply-To: <599517@nixpkgs.nixlore.dev>
References: <599517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599517/commits/64e9a9ebec06cb8924e89cb87300b06d4b7515d9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate BloodHound compatible JSON from logs

https://github.com/coffeegist/bofhound
---
 pkgs/by-name/bo/bofhound/package.nix | 68 ++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/bo/bofhound/package.nix

diff --git a/pkgs/by-name/bo/bofhound/package.nix b/pkgs/by-name/bo/bofhound/package.nix
new file mode 100644
index 000000000000..7e5e30bad270
--- /dev/null
+++ b/pkgs/by-name/bo/bofhound/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "bofhound";
+  version = "0.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "coffeegist";
+    repo = "bofhound";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ry8L8g7b4OjIta8LKLgb68RYlL7uULauCQtO28Zb7bw=";
+  };
+
+  pythonRelaxDeps = true;
+
+  pythonRemoveDeps = [ "future" ];
+
+  build-system = with python3Packages; [ poetry-core ];
+
+  dependencies = with python3Packages; [
+    adidnsdump
+    asn1crypto
+    bloodhound
+    cffi
+    chardet
+    click
+    cryptography
+    dnspython
+    flask
+    impacket
+    itsdangerous
+    jinja2
+    ldap3
+    ldapdomaindump
+    markupsafe
+    mythic
+    pyasn1
+    pycparser
+    pycryptodomex
+    pyopenssl
+    requests
+    rich
+    typer
+    websockets
+    werkzeug
+  ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "bofhound" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Generate BloodHound compatible JSON from logs";
+    homepage = "https://github.com/coffeegist/bofhound";
+    changelog = "https://github.com/coffeegist/bofhound/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsdOriginal;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "bofhound";
+  };
+})
