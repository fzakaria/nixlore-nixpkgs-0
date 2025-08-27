From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwdsphinx: init at 2.0.3
Date: Wed, 27 Aug 2025 03:58:45 +0000
Message-ID: <437378.patch.e986605cacbf@nixpkgs.nixlore.dev>
In-Reply-To: <437378@nixpkgs.nixlore.dev>
References: <437378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437378/commits/e986605cacbf29a38f75ee2ba2961a90c996eec6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pw/pwdsphinx/package.nix | 74 +++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/pw/pwdsphinx/package.nix

diff --git a/pkgs/by-name/pw/pwdsphinx/package.nix b/pkgs/by-name/pw/pwdsphinx/package.nix
new file mode 100644
index 000000000000..73ce0ed9eef9
--- /dev/null
+++ b/pkgs/by-name/pw/pwdsphinx/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  installShellFiles,
+  pandoc,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pwdsphinx";
+  version = "2.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "stef";
+    repo = "pwdsphinx";
+    tag = "v${version}";
+    hash = "sha256-COSfA5QqIGWEnahmo5klFECK7XjyabGs1nG9vyhj/DM=";
+  };
+
+  postPatch = ''
+    substituteInPlace ./setup.py \
+      --replace-fail 'zxcvbn-python' 'zxcvbn'
+  '';
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    cbor2
+    pyequihash
+    pyoprf
+    pysodium
+    qrcodegen
+    securestring
+    zxcvbn
+  ];
+
+  # for man pages
+  nativeBuildInputs = [
+    installShellFiles
+    pandoc
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/doc/pwdsphinx/
+    cp -r ./configs $out/share/doc/pwdsphinx/
+    installManPage man/*.1
+  '';
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  preCheck = ''
+    mkdir -p ~/.config/sphinx
+    cp ${src}/configs/config ~/.config/sphinx/config
+    # command fails without key but the command generates the key, so always pass
+    $out/bin/sphinx init || true
+  '';
+
+  pythonImportsCheck = [ "pwdsphinx" ];
+
+  meta = {
+    description = "Native backend for web-extensions for Sphinx-based password storage";
+    homepage = "https://www.ctrlc.hu/~stef/blog/posts/sphinx.html";
+    downloadPage = "https://github.com/stef/pwdsphinx";
+    changelog = "https://github.com/stef/pwdsphinx/releases/tag/v${version}";
+    teams = [ lib.teams.ngi ];
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "sphinx";
+  };
+}
