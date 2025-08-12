From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] github-to-sops: init at 2.0.0
Date: Tue, 12 Aug 2025 19:39:18 +0000
Message-ID: <433178.patch.12312b94c439@nixpkgs.nixlore.dev>
In-Reply-To: <433178@nixpkgs.nixlore.dev>
References: <433178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433178/commits/12312b94c439ed3c97d950a6d69076b84eed1c31
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-to-sops/package.nix | 50 ++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/gi/github-to-sops/package.nix

diff --git a/pkgs/by-name/gi/github-to-sops/package.nix b/pkgs/by-name/gi/github-to-sops/package.nix
new file mode 100644
index 000000000000..a347a655f61e
--- /dev/null
+++ b/pkgs/by-name/gi/github-to-sops/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch2,
+  python3Packages,
+  sops,
+  versionCheckHook,
+  nix-update-script,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "github-to-sops";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tarasglek";
+    repo = "github-to-sops";
+    tag = "v${version}";
+    hash = "sha256-HwJay5GaEWhXBsRijSgxX+FMKX7wIwssDVoekPKJ67M=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = [
+    sops
+  ];
+
+  patches = [
+    (fetchpatch2 {
+      name = "use-compliant-license-schema.patch";
+      url = "https://github.com/tarasglek/github-to-sops/commit/798c864f1537f668fbaf7802651ec8beb998a7af.patch?full_index=1";
+      hash = "sha256-udBO5dN8RCclXpkTj/gU6zcUcaoM+G9jPEw4dCZ+oT4=";
+    })
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for managing infrastructure secrets in git repositories using SOPS and GitHub SSH keys";
+    homepage = "https://github.com/tarasglek/github-to-sops";
+    license = lib.licenses.mit;
+    mainProgram = "github-to-sops";
+    maintainers = with lib.maintainers; [ typedrat ];
+  };
+}
