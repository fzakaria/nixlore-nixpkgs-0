From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] copr-cli: init at 2.6
Date: Tue, 27 Oct 2026 13:43:22 +0000
Message-ID: <579657.patch.68c944e46403@nixpkgs.nixlore.dev>
In-Reply-To: <579657@nixpkgs.nixlore.dev>
References: <579657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579657/commits/68c944e46403ba419b8e913ad1405c32f8a1d072
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/co/copr-cli/package.nix | 70 ++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/co/copr-cli/package.nix

diff --git a/pkgs/by-name/co/copr-cli/package.nix b/pkgs/by-name/co/copr-cli/package.nix
new file mode 100644
index 000000000000..6f4b02090842
--- /dev/null
+++ b/pkgs/by-name/co/copr-cli/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  asciidoctor,
+  fetchPypi,
+  installShellFiles,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "copr-cli";
+  version = "2.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "copr_cli";
+    inherit (finalAttrs) version;
+    hash = "sha256-smNR1kg8IcN0p2iVFZlNMpHy1GqhEQJEAv04qdvhBLM=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies =
+    with python3Packages;
+    [
+      argcomplete
+      copr
+      humanize
+      jinja2
+      rich
+      setuptools
+    ]
+    ++ copr.optional-dependencies.gssapi;
+
+  nativeBuildInputs = [
+    asciidoctor
+    installShellFiles
+    python3Packages.argcomplete
+  ];
+
+  postBuild = ''
+    asciidoctor -b manpage -o copr-cli.1 man/copr-cli.1.asciidoc
+  '';
+
+  postInstall = ''
+    installManPage copr-cli.1 man/copr.1
+    installShellCompletion --cmd copr-cli \
+      --bash <(register-python-argcomplete copr-cli --shell bash) \
+      --zsh <(register-python-argcomplete copr-cli --shell zsh) \
+      --fish <(register-python-argcomplete copr-cli --shell fish)
+  '';
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    responses
+  ];
+
+  pythonImportsCheck = [ "copr_cli" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Command line interface for the Copr build service";
+    homepage = "https://github.com/fedora-copr/copr";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ katexochen ];
+    mainProgram = "copr-cli";
+  };
+})
