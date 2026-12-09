From: "josh simmons" <jcpsimmons@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mogmux: init at 0.4.0
Date: Wed, 09 Dec 2026 18:41:17 +0000
Message-ID: <599962.patch.4cf504f343aa@nixpkgs.nixlore.dev>
In-Reply-To: <599962@nixpkgs.nixlore.dev>
References: <599962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599962/commits/4cf504f343aade31611ec3221e9a34191f1f9488
X-GitHub-Login: jcpsimmons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mogmux/package.nix | 68 ++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/mo/mogmux/package.nix

diff --git a/pkgs/by-name/mo/mogmux/package.nix b/pkgs/by-name/mo/mogmux/package.nix
new file mode 100644
index 000000000000..db961e2ce060
--- /dev/null
+++ b/pkgs/by-name/mo/mogmux/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  installShellFiles,
+  git,
+  zellij,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "mogmux";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jcpsimmons";
+    repo = "mogmux";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ANUH8xSED8keygljES5L16MfwrMVpPkGs0KgfictNHY=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ zellij ])
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.unittestCheckHook
+    git
+  ];
+
+  preCheck = ''
+    export MOGMUX_STATE_DIR="$(mktemp -d)"
+  '';
+
+  unittestFlags = [
+    "-s"
+    "tests"
+  ];
+
+  pythonImportsCheck = [ "mogmux" ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd mog \
+      --zsh <($out/bin/mog completion zsh)
+  '';
+
+  meta = {
+    description = "Configurable multi-agent Zellij workspace with live task titles and floating mission control";
+    homepage = "https://github.com/jcpsimmons/mogmux";
+    changelog = "https://github.com/jcpsimmons/mogmux/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jcpsimmons ];
+    mainProgram = "mog";
+    platforms = lib.platforms.unix;
+  };
+})
