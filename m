From: "ethernet" <arilotter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awscli: 1.44.21 -> 1.46.1
Date: Mon, 30 Nov 2026 08:45:23 +0000
Message-ID: <595462.patch.c932128cbbdb@nixpkgs.nixlore.dev>
In-Reply-To: <595462@nixpkgs.nixlore.dev>
References: <595462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595462/commits/c932128cbbdbaf9c89949ee4bde7674e924544c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

master fails pythonRuntimeDepsCheck because awscli still requires
botocore 1.42.31 and s3transfer <0.17.0, while the shared packages are
1.43.79 and 0.19.2.

follow up marijanp's update in #547241, which was closed without
merging.
the shared library updates landed separately in #554025. its awscli
1.45.56 update still requires botocore 1.43.56, so it cannot be applied
unchanged to current master.

upstream vendors botocore and s3transfer starting with 1.46.0. use the
current release, declare the remaining dependencies directly, and use
the system CA bundle for bundled botocore, as awscli2 already does.
remove the checks that require a shared botocore dependency.

https://github.com/aws/aws-cli/blob/1.46.1/CHANGELOG.rst

(cherry picked from commit 8773b848e345d9d6be5e1f42e07647f04530dce7)
---
 pkgs/by-name/aw/awscli/package.nix | 159 ++++++++++++++---------------
 1 file changed, 76 insertions(+), 83 deletions(-)

diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
index 7eb4ed29690a..935f50fd338f 100644
--- a/pkgs/by-name/aw/awscli/package.nix
+++ b/pkgs/by-name/aw/awscli/package.nix
@@ -2,92 +2,85 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  cacert,
   groff,
   less,
   nix-update-script,
-  testers,
-  awscli,
   versionCheckHook,
 }:
 
-let
-  self = python3Packages.buildPythonApplication (finalAttrs: {
-    pname = "awscli";
-    # N.B: if you change this, change botocore and boto3 to a matching version too
-    # check e.g. https://github.com/aws/aws-cli/blob/1.33.21/setup.py
-    version = "1.44.21";
-    pyproject = true;
-
-    src = fetchFromGitHub {
-      owner = "aws";
-      repo = "aws-cli";
-      tag = finalAttrs.version;
-      hash = "sha256-yQFK1YjehmACZGMXfMQLc5OiiIGDO08OtwFSpaRyi58=";
-    };
-
-    pythonRelaxDeps = [
-      # botocore must not be relaxed
-      "docutils"
-      "rsa"
-    ];
-
-    build-system = with python3Packages; [
-      setuptools
-    ];
-
-    dependencies = with python3Packages; [
-      botocore
-      docutils
-      s3transfer
-      pyyaml
-      colorama
-      rsa
-
-      groff
-      less
-    ];
-
-    postInstall = ''
-      mkdir -p $out/share/bash-completion/completions
-      echo "complete -C $out/bin/aws_completer aws" > $out/share/bash-completion/completions/awscli
-
-      mkdir -p $out/share/zsh/site-functions
-      mv $out/bin/aws_zsh_completer.sh $out/share/zsh/site-functions
-
-      rm $out/bin/aws.cmd
-    '';
-
-    doInstallCheck = true;
-
-    installCheckPhase = ''
-      runHook preInstallCheck
-
-      $out/bin/aws --version | grep "${python3Packages.botocore.version}"
-      $out/bin/aws --version | grep "${finalAttrs.version}"
-
-      runHook postInstallCheck
-    '';
-
-    nativeInstallCheckInputs = [
-      versionCheckHook
-    ];
-
-    passthru = {
-      python = python3Packages.python; # for aws_shell
-      updateScript = nix-update-script {
-        extraArgs = [ "--version=skip" ];
-      };
-    };
-
-    meta = {
-      homepage = "https://aws.amazon.com/cli/";
-      changelog = "https://github.com/aws/aws-cli/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
-      description = "Unified tool to manage your AWS services";
-      license = lib.licenses.asl20;
-      mainProgram = "aws";
-      maintainers = with lib.maintainers; [ anthonyroussel ];
-    };
-  });
-in
-assert self ? pythonRelaxDeps -> !(lib.elem "botocore" self.pythonRelaxDeps);
-self
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "awscli";
+  version = "1.46.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "aws-cli";
+    tag = finalAttrs.version;
+    hash = "sha256-qA4FOgzulvGDQoCDeooID/A7ASfVi25NJayOxTc6wqo=";
+  };
+
+  postPatch = ''
+    ln -sf ${cacert}/etc/ssl/certs/ca-no-trust-rules-bundle.crt awscli/botocore/cacert.pem
+  '';
+
+  pythonRelaxDeps = [
+    "docutils"
+    "rsa"
+  ];
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    docutils
+    jmespath
+    python-dateutil
+    urllib3
+    pyyaml
+    colorama
+    rsa
+
+    groff
+    less
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/bash-completion/completions
+    echo "complete -C $out/bin/aws_completer aws" > $out/share/bash-completion/completions/awscli
+
+    mkdir -p $out/share/zsh/site-functions
+    mv $out/bin/aws_zsh_completer.sh $out/share/zsh/site-functions
+
+    rm $out/bin/aws.cmd
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/aws --version | grep "${finalAttrs.version}"
+
+    runHook postInstallCheck
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  passthru = {
+    inherit (python3Packages) python; # for aws_shell
+  };
+
+  meta = {
+    homepage = "https://aws.amazon.com/cli/";
+    changelog = "https://github.com/aws/aws-cli/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    description = "Unified tool to manage your AWS services";
+    license = lib.licenses.asl20;
+    mainProgram = "aws";
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+  };
+})
