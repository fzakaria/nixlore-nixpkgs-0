From: "gbhu753" <gbhu753@aucklanduni.ac.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kitops: init at 1.15.0
Date: Mon, 29 Jun 2026 23:23:18 +0000
Message-ID: <536838.patch.e49cb845fca8@nixpkgs.nixlore.dev>
In-Reply-To: <536838@nixpkgs.nixlore.dev>
References: <536838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536838/commits/e49cb845fca8a55fede312118dd0dedb488840f6
X-GitHub-Login: GBHU753
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitops/package.nix | 57 ++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ki/kitops/package.nix

diff --git a/pkgs/by-name/ki/kitops/package.nix b/pkgs/by-name/ki/kitops/package.nix
new file mode 100644
index 000000000000..bb32cd1d4966
--- /dev/null
+++ b/pkgs/by-name/ki/kitops/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+  pname = "kitops";
+  version = "1.15.0";
+
+  src = fetchFromGitHub {
+    owner = "kitops-ml";
+    repo = "kitops";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ySn91TIkWOd3myjcscmcN0jhbjp0mAYm9R2nG0bnTVo=";
+  };
+
+  vendorHash = "sha256-lT1xSuwEZMVjy18pQSuqybfgULyagJX4hCWUYdNrQ8M=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-X github.com/kitops-ml/kitops/pkg/lib/constants.Version=v${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/kitops $out/bin/kit
+  '';
+
+  # The testing/ integration suite requires network access.
+  doCheck = false;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  # kit's root command resolves a config home directory via $KITOPS_HOME
+  # (falling back to XDG-style paths); without it the version subcommand
+  # exits before printing its version, so point it at TMPDIR for the check.
+  # versionCheckHook wipes the environment unless the var is listed here.
+  versionCheckKeepEnvironment = [ "KITOPS_HOME" ];
+  preVersionCheck = ''
+    export KITOPS_HOME="$TMPDIR"
+  '';
+
+  meta = {
+    description = "Open source DevOps tool for packaging and versioning AI/ML models, datasets, code, and configuration into an OCI Artifact";
+    homepage = "https://github.com/kitops-ml/kitops";
+    changelog = "https://github.com/kitops-ml/kitops/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ gbhu753 ];
+    mainProgram = "kit";
+  };
+})
