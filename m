From: =?utf-8?q?Ondrej_Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testing-farm: init at 0.0.40
Date: Wed, 19 Aug 2026 10:44:10 +0000
Message-ID: <554248.patch.305b93f4c2d5@nixpkgs.nixlore.dev>
In-Reply-To: <554248@nixpkgs.nixlore.dev>
References: <554248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554248/commits/305b93f4c2d5c902b00c8017634f792087d5479c
X-GitHub-Login: WOnder93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the CLI for Testing Farm - a testing service provided by Red Hat
both for its own and open-source projects.
---
 pkgs/by-name/te/testing-farm/package.nix | 78 ++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/te/testing-farm/package.nix

diff --git a/pkgs/by-name/te/testing-farm/package.nix b/pkgs/by-name/te/testing-farm/package.nix
new file mode 100644
index 000000000000..37234fca3f47
--- /dev/null
+++ b/pkgs/by-name/te/testing-farm/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitLab,
+  installShellFiles,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "testing-farm";
+  version = "0.0.40";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "testing-farm";
+    repo = "cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8oHy0oSwHHhQ3hitmz06/gEUY3L2K8fUuLUVxcy+Q2Y=";
+  };
+
+  build-system = [
+    python3Packages.poetry-core
+    python3Packages.poetry-dynamic-versioning
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    colorama
+    cryptography
+    dynaconf
+    keyring
+    pendulum
+    python-dotenv
+    requests
+    rich
+    ruamel-yaml
+    shellingham
+    typer
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  # Generate shell completion scripts with typer
+  postInstall = ''
+    gen_completion() {
+      local shell="$1"
+      ${python3Packages.python.interpreter} -c "
+        import typer.completion
+        print(typer.completion.get_completion_script(
+          prog_name='testing-farm',
+          complete_var='_TESTING_FARM_COMPLETE',
+          shell='$shell'))
+      "
+    }
+
+    installShellCompletion --cmd testing-farm \
+      --bash <(gen_completion bash) \
+      --fish <(gen_completion fish) \
+      --zsh <(gen_completion zsh)
+  '';
+
+  pythonImportsCheck = [
+    "tft.cli"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Testing Farm's CLI tool";
+    homepage = "https://testing-farm.io/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ WOnder93 ];
+    mainProgram = "testing-farm";
+  };
+})
