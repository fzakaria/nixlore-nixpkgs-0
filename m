From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] justx: init at 0.5.2
Date: Sun, 15 Mar 2026 20:41:17 +0000
Message-ID: <500202.patch.ede39efd7785@nixpkgs.nixlore.dev>
In-Reply-To: <500202@nixpkgs.nixlore.dev>
References: <500202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500202/commits/ede39efd7785335d509c56025f715315bb1dab88
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/justx/package.nix | 72 +++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ju/justx/package.nix

diff --git a/pkgs/by-name/ju/justx/package.nix b/pkgs/by-name/ju/justx/package.nix
new file mode 100644
index 000000000000..88510de52ee2
--- /dev/null
+++ b/pkgs/by-name/ju/justx/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  just,
+  makeWrapper,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "justx";
+  version = "0.5.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fpgmaas";
+    repo = "justx";
+    tag = finalAttrs.version;
+    hash = "sha256-eSV959rMcxiLBYoVRsF6XIf4ktZZOVm2oi6etBqJJxo=";
+  };
+
+  pythonRelaxDeps = [
+    "rich"
+    "textual"
+  ];
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    pydantic
+    questionary
+    rich
+    textual
+  ];
+
+  pythonImportsCheck = [
+    "justx"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # Version in pyproject.toml does that match the release tag version.
+  # Remove this patch once they are fixed in the project to be in sync.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.0.1"' 'version = "${finalAttrs.version}"'
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  postFixup = ''
+    wrapProgram "$out/bin/justx" \
+      --prefix PATH : "${lib.makeBinPath [ just ]}"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI command launcher built on top of just";
+    homepage = "https://fpgmaas.github.io/justx/";
+    downloadPage = "https://github.com/fpgmaas/justx";
+    changelog = "https://github.com/fpgmaas/justx/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "justx";
+  };
+})
