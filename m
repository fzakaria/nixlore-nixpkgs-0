From: "Sebastien Rousseau" <sebastienrousseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] standards-sync: init at 0.0.15
Date: Wed, 25 Nov 2026 20:32:24 +0000
Message-ID: <593268.patch.d149333c8b77@nixpkgs.nixlore.dev>
In-Reply-To: <593268@nixpkgs.nixlore.dev>
References: <593268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593268/commits/d149333c8b77fbffd6d23923def6970a46fec0b7
X-GitHub-Login: sebastienrousseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sebastien Rousseau <sebastienrousseau@users.noreply.github.com>
---
 pkgs/by-name/st/standards-sync/package.nix | 81 ++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/st/standards-sync/package.nix

diff --git a/pkgs/by-name/st/standards-sync/package.nix b/pkgs/by-name/st/standards-sync/package.nix
new file mode 100644
index 000000000000..d70365c2462a
--- /dev/null
+++ b/pkgs/by-name/st/standards-sync/package.nix
@@ -0,0 +1,81 @@
+# The nixpkgs expression (pkgs/by-name/st/standards-sync/package.nix),
+# built from the PyPI sdist; CI builds it with callPackage against nixpkgs.
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  installShellFiles,
+  git,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "standards-sync";
+  version = "0.0.15";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "standards_sync";
+    inherit version;
+    hash = "sha256-DVb0d8Gq0NhODLTf9BNiAoQ+NzvtYJoosW9ANNzoD5c=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    python3Packages.argparse-manpage
+    python3Packages.shtab
+  ];
+
+  # The sync check compares against every version the standards repository
+  # committed, with git.
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ git ])
+  ];
+
+  postInstall = ''
+    argparse-manpage --pyfile scripts/sync.py --function build_parser \
+      --prog standards-sync --project-name standards --version ${version} \
+      --author "Sebastien Rousseau" --manual-title "standards-sync manual" \
+      --description "keep the code standards in sync" \
+      --url ${meta.homepage} --output standards-sync.1
+    installManPage standards-sync.1
+    for shell in bash zsh; do
+      PYTHONPATH=scripts shtab --shell=$shell --prog standards-sync sync.build_parser > standards-sync.$shell
+    done
+    installShellCompletion --cmd standards-sync --bash standards-sync.bash --zsh standards-sync.zsh
+    # Only newer shtab releases write fish completions; nixpkgs 26.05's cannot.
+    if shtab --help | grep -q fish; then
+      PYTHONPATH=scripts shtab --shell=fish --prog standards-sync sync.build_parser > standards-sync.fish
+      installShellCompletion --cmd standards-sync --fish standards-sync.fish
+    fi
+  '';
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    python3Packages.hypothesis
+    git
+  ];
+
+  enabledTestPaths = [
+    "tests/test_sync.py"
+    "fuzz/test_fuzz_sync.py"
+  ];
+
+  pythonImportsCheck = [ "standards_sync" ];
+
+  meta = {
+    description = "Keep the code standards in sync without losing edits";
+    homepage = "https://github.com/sebastienrousseau/standards";
+    changelog = "https://github.com/sebastienrousseau/standards/blob/v${version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ sebastienrousseau ];
+    mainProgram = "standards-sync";
+  };
+}
