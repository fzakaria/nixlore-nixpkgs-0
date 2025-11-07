From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pyhanko-cli: init at 0.2.0
Date: Fri, 07 Nov 2025 21:31:25 +0000
Message-ID: <459577.patch.1833e4b2091c@nixpkgs.nixlore.dev>
In-Reply-To: <459577@nixpkgs.nixlore.dev>
References: <459577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459577/commits/1833e4b2091c995154d6efd84c3705220403afd0
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyhanko-cli/package.nix | 66 +++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/py/pyhanko-cli/package.nix

diff --git a/pkgs/by-name/py/pyhanko-cli/package.nix b/pkgs/by-name/py/pyhanko-cli/package.nix
new file mode 100644
index 000000000000..93c275e08ea0
--- /dev/null
+++ b/pkgs/by-name/py/pyhanko-cli/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  nix-update-script,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "pyhanko-cli";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MatthiasValvekens";
+    repo = "pyhanko";
+    tag = "pyhanko-cli/v${version}";
+    hash = "sha256-ZDHAcI2yoiVifYt05V85lz8mJmoyi10g4XoLQ+LhLHE=";
+  };
+
+  sourceRoot = "${src.name}/pkgs/pyhanko-cli";
+
+  postPatch = ''
+    substituteInPlace src/pyhanko/cli/version.py \
+      --replace-fail "0.0.0.dev1" "${version}" \
+      --replace-fail "(0, 0, 0, 'dev1')" "tuple(\"${version}\".split(\".\"))"
+    substituteInPlace pyproject.toml \
+      --replace-fail "0.0.0.dev1" "${version}"
+  '';
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies =
+    with python3Packages;
+    [
+      asn1crypto
+      tzlocal
+      pyhanko
+      pyhanko-certvalidator
+      click
+      platformdirs
+    ]
+    ++ lib.flatten (lib.attrValues pyhanko.optional-dependencies);
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pyhanko.testData
+    requests-mock
+    freezegun
+    certomancer
+    aiohttp
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex=pyhanko-cli/v(.*)"
+    ];
+  };
+
+  meta = {
+    description = "Sign and stamp PDF files";
+    mainProgram = "pyhanko";
+    homepage = "https://github.com/MatthiasValvekens/pyHanko/tree/master/pkgs/pyhanko-cli";
+    changelog = "https://github.com/MatthiasValvekens/pyHanko/blob/pyhanko-cli/${src.tag}/docs/changelog.rst#pyhanko-cli";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.antonmosich ];
+  };
+}
