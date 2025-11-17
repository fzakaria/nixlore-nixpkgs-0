From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaml-shellcheck: init at 1.8.0
Date: Mon, 17 Nov 2025 20:21:19 +0000
Message-ID: <462689.patch.5ac6f38001dd@nixpkgs.nixlore.dev>
In-Reply-To: <462689@nixpkgs.nixlore.dev>
References: <462689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462689/commits/5ac6f38001dd2c1a9c44bf2db145c23da1d119d0
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaml-shellcheck/package.nix | 55 +++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ya/yaml-shellcheck/package.nix

diff --git a/pkgs/by-name/ya/yaml-shellcheck/package.nix b/pkgs/by-name/ya/yaml-shellcheck/package.nix
new file mode 100644
index 000000000000..a1d9c794a43c
--- /dev/null
+++ b/pkgs/by-name/ya/yaml-shellcheck/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  shellcheck,
+  makeWrapper,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "yaml-shellcheck";
+  version = "1.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mschuett";
+    repo = "yaml-shellcheck";
+    tag = "v${version}";
+    hash = "sha256-I+HkpUV1OCXau+i/ni0WX2bzTPFI705hrmVL9W9Co+8=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"ruamel.yaml" = "0.18.15"' '"ruamel.yaml" = "0.18.16"'
+  '';
+
+  build-system = [
+    python3Packages.poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    ruamel-yaml
+  ];
+
+  pythonImportsCheck = [
+    "yaml_shellcheck"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram  $out/bin/${meta.mainProgram} --prefix PATH : "${lib.makeBinPath [ shellcheck ]}"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Wrapper script to run shellcheck on YAML CI-config files";
+    homepage = "https://github.com/mschuett/yaml-shellcheck";
+    changelog = "https://github.com/mschuett/yaml-shellcheck/releases/tag/v${version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "yaml_shellcheck";
+  };
+}
