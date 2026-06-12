From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npm-groovy-lint: init at 17.0.5
Date: Fri, 12 Jun 2026 20:17:16 +0000
Message-ID: <531136.patch.fe14e362b27d@nixpkgs.nixlore.dev>
In-Reply-To: <531136@nixpkgs.nixlore.dev>
References: <531136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531136/commits/fe14e362b27d99fade2c6b5db6f9fa81c3c1f2fb
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npm-groovy-lint/package.nix | 46 +++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/np/npm-groovy-lint/package.nix

diff --git a/pkgs/by-name/np/npm-groovy-lint/package.nix b/pkgs/by-name/np/npm-groovy-lint/package.nix
new file mode 100644
index 000000000000..62d3301f4f94
--- /dev/null
+++ b/pkgs/by-name/np/npm-groovy-lint/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  buildNpmPackage,
+  versionCheckHook,
+  jdk,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "npm-groovy-lint";
+  version = "17.0.5";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "nvuillam";
+    repo = "npm-groovy-lint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Cq4SPOqR2mb2Foc1jlrA6B7qJBcmgLfcC84iTc4+tcw=";
+  };
+
+  npmDepsHash = "sha256-XGXiuqA0JmuFVretXDjWejV9HJAK6eWR9/LR3rUI99s=";
+
+  passthru.updateScript = nix-update-script { };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ jdk ])
+  ];
+
+  meta = {
+    description = "Lint, format and auto-fix your Groovy / Jenkinsfile / Gradle files using command line";
+    homepage = "https://github.com/nvuillam/npm-groovy-lint";
+    changelog = "https://github.com/nvuillam/npm-groovy-lint/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+    mainProgram = "npm-groovy-lint";
+    platforms = lib.platforms.all;
+  };
+})
