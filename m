From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awsume: migrate to by-name
Date: Sat, 26 Jul 2025 13:47:34 +0000
Message-ID: <428607.patch.b56e34b54022@nixpkgs.nixlore.dev>
In-Reply-To: <428607@nixpkgs.nixlore.dev>
References: <428607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428607/commits/b56e34b54022a864ede429d7f78c6662d7f29b36
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

awsume: refactor package definitions

awsume: fix python path

Use python3 from build instead of host

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/aw/awsume/package.nix  | 57 +++++++++++++++++++++++++
 pkgs/tools/admin/awsume/default.nix | 64 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 -
 3 files changed, 57 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/aw/awsume/package.nix
 delete mode 100644 pkgs/tools/admin/awsume/default.nix

diff --git a/pkgs/by-name/aw/awsume/package.nix b/pkgs/by-name/aw/awsume/package.nix
new file mode 100644
index 000000000000..2a31bff4f1c4
--- /dev/null
+++ b/pkgs/by-name/aw/awsume/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  installShellFiles,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "awsume";
+  version = "4.5.5";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "trek10inc";
+    repo = "awsume";
+    tag = version;
+    hash = "sha256-lm9YANYckyHDoNbB1wytBm55iyBmUuxFPmZupfpReqc=";
+  };
+
+  AWSUME_SKIP_ALIAS_SETUP = 1;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  dependencies = with python3Packages; [
+    colorama
+    boto3
+    psutil
+    pluggy
+    pyyaml
+    setuptools
+  ];
+
+  postPatch = ''
+    patchShebangs shell_scripts
+    substituteInPlace shell_scripts/{awsume,awsume.fish} --replace-fail "awsumepy" "$out/bin/awsumepy"
+    substituteInPlace awsume/configure/autocomplete.py --replace-fail "awsume-autocomplete" "$out/bin/awsume-autocomplete"
+  '';
+
+  postInstall = ''
+    installShellCompletion --cmd awsume \
+      --bash <(PYTHONPATH=./awsume/configure python3 -c"import autocomplete; print(autocomplete.SCRIPTS['bash'])") \
+      --zsh <(PYTHONPATH=./awsume/configure python3 -c"import autocomplete; print(autocomplete.ZSH_AUTOCOMPLETE_FUNCTION)") \
+      --fish <(PYTHONPATH=./awsume/configure python3 -c"import autocomplete; print(autocomplete.SCRIPTS['fish'])") \
+
+    rm -f $out/bin/awsume.bat
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "Utility for easily assuming AWS IAM roles from the command line";
+    homepage = "https://github.com/trek10inc/awsume";
+    license = lib.licenses.mit;
+    mainProgram = "awsume";
+    maintainers = with lib.maintainers; [ nilp0inter ];
+  };
+}
diff --git a/pkgs/tools/admin/awsume/default.nix b/pkgs/tools/admin/awsume/default.nix
deleted file mode 100644
index 85cecfa4659b..000000000000
--- a/pkgs/tools/admin/awsume/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  python,
-  installShellFiles,
-  buildPythonApplication,
-  fetchFromGitHub,
-  boto3,
-  colorama,
-  psutil,
-  pluggy,
-  pyyaml,
-  setuptools,
-}:
-
-buildPythonApplication rec {
-  pname = "awsume";
-  version = "4.5.5";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "trek10inc";
-    repo = "awsume";
-    rev = version;
-    sha256 = "sha256-lm9YANYckyHDoNbB1wytBm55iyBmUuxFPmZupfpReqc=";
-  };
-
-  AWSUME_SKIP_ALIAS_SETUP = 1;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  propagatedBuildInputs = [
-    colorama
-    boto3
-    psutil
-    pluggy
-    pyyaml
-    setuptools
-  ];
-
-  postPatch = ''
-    patchShebangs shell_scripts
-    substituteInPlace shell_scripts/{awsume,awsume.fish} --replace-fail "awsumepy" "$out/bin/awsumepy"
-    substituteInPlace awsume/configure/autocomplete.py --replace-fail "awsume-autocomplete" "$out/bin/awsume-autocomplete"
-  '';
-
-  postInstall = ''
-    installShellCompletion --cmd awsume \
-      --bash <(PYTHONPATH=./awsume/configure ${python}/bin/python3 -c"import autocomplete; print(autocomplete.SCRIPTS['bash'])") \
-      --zsh <(PYTHONPATH=./awsume/configure ${python}/bin/python3 -c"import autocomplete; print(autocomplete.ZSH_AUTOCOMPLETE_FUNCTION)") \
-      --fish <(PYTHONPATH=./awsume/configure ${python}/bin/python3 -c"import autocomplete; print(autocomplete.SCRIPTS['fish'])") \
-
-    rm -f $out/bin/awsume.bat
-  '';
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Utility for easily assuming AWS IAM roles from the command line";
-    homepage = "https://github.com/trek10inc/awsume";
-    license = [ licenses.mit ];
-    mainProgram = "awsume";
-    maintainers = [ maintainers.nilp0inter ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15b7b79653f4..985d33c2f7b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1614,8 +1614,6 @@ with pkgs;
 
   autoflake = with python3.pkgs; toPythonApplication autoflake;
 
-  awsume = python3Packages.callPackage ../tools/admin/awsume { };
-
   aws-mfa = python3Packages.callPackage ../tools/admin/aws-mfa { };
 
   azure-cli-extensions = recurseIntoAttrs azure-cli.extensions;
