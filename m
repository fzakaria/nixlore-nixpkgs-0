From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettier-package-json: init at 2.7.0
Date: Thu, 01 Oct 2026 19:04:52 +0000
Message-ID: <569135.patch.c048a582b550@nixpkgs.nixlore.dev>
In-Reply-To: <569135@nixpkgs.nixlore.dev>
References: <569135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569135/commits/c048a582b550a5574c3f3783c86e3a232a6cf63d
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cameronhunter/prettier-package-json

Assisted-by: nix-init
---
 .../pr/prettier-package-json/package.nix      | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/pr/prettier-package-json/package.nix

diff --git a/pkgs/by-name/pr/prettier-package-json/package.nix b/pkgs/by-name/pr/prettier-package-json/package.nix
new file mode 100644
index 000000000000..91a89ac38ca9
--- /dev/null
+++ b/pkgs/by-name/pr/prettier-package-json/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  yarnInstallHook,
+  nodejs,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prettier-package-json";
+  version = "2.7.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "cameronhunter";
+    repo = "prettier-package-json";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sqvuWZ0DaeL1psL6uZdnDpxHO5naE/hKMsLqhkT7zA4=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-dCEIMzvReaLsCzxEk1CGWhD8y+hM0j5H+5ZAyn5DMeI=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    # Needed for executing package.json scripts
+    nodejs
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Prettier formatter for package.json files";
+    homepage = "https://github.com/cameronhunter/prettier-package-json";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "prettier-package-json";
+    platforms = lib.platforms.all;
+  };
+})
