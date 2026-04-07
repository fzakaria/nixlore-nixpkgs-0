From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changesets-cli: init at 2.30.0
Date: Tue, 07 Apr 2026 23:13:20 +0000
Message-ID: <507755.patch.aab56378c226@nixpkgs.nixlore.dev>
In-Reply-To: <507755@nixpkgs.nixlore.dev>
References: <507755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507755/commits/aab56378c2265ec4194c585cfe195642ee8aac7a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/changesets-cli/package.nix | 87 ++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/ch/changesets-cli/package.nix

diff --git a/pkgs/by-name/ch/changesets-cli/package.nix b/pkgs/by-name/ch/changesets-cli/package.nix
new file mode 100644
index 000000000000..05eebcf25a00
--- /dev/null
+++ b/pkgs/by-name/ch/changesets-cli/package.nix
@@ -0,0 +1,87 @@
+{
+  fetchFromGitHub,
+  fetchYarnDeps,
+  lib,
+  nix-update-script,
+  nodejs,
+  stdenv,
+  versionCheckHook,
+  yarnBuildHook,
+  yarnConfigHook,
+  yarnInstallHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "changesets-cli";
+  version = "2.30.0";
+
+  src = fetchFromGitHub {
+    owner = "changesets";
+    repo = "changesets";
+    tag = "@changesets/cli@${finalAttrs.version}";
+    hash = "sha256-e8tzFRHLKAV/NZ2zrocU4SYZGag9ccUmNkIbLeomdEs=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-QvCMzUveMNrGwwVR48ZhNRP60giqqnkhg3pu8upiiBc=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    nodejs
+  ];
+
+  buildInputs = [ nodejs ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  __structuredAttrs = true;
+  doInstallCheck = true;
+  strictDeps = true;
+  yarnKeepDevDeps = true; # Does not run otherwise
+
+  # Don't ignore the dist/ files.
+  # If we don't do this, yarn doesn't pack them during yarnInstallHook.
+  postPatch = ''
+    substituteInPlace .gitignore --replace-fail "dist/" ""
+  '';
+
+  postInstall = ''
+    mkdir $out/bin
+    ln -srL $out/lib/node_modules/@changesets/repository/node_modules/.bin/changeset $out/bin/changeset
+  '';
+
+  preFixup = ''
+    # Although we can't remove all dependencies that yarn thinks are
+    # dev dependencies easily, because some are actually required at runtime,
+    # we can remove some of the largest ones.
+    rm -rf $out/lib/node_modules/@changesets/repository/node_modules/{typescript,@types,*eslint*,*rollup}
+
+    # Delete all non-runtime subpackages of babel
+    find $out/lib/node_modules/@changesets/repository/node_modules/@babel -mindepth 1 -maxdepth 1 ! -name runtime -type d -exec rm -rf {} +
+
+    # None of these symlinks are needed, and some are broken
+    find "$out/lib/node_modules" -type d -name '.bin' -exec rm -rf {} +
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "@changesets/cli@([\\d.]*)"
+      ];
+    };
+  };
+
+  meta = {
+    changelog = "https://github.com/changesets/changesets/blob/${finalAttrs.src.tag}/packages/cli/CHANGELOG.md";
+    description = "Versioning and changelog manager with a focus on monorepos";
+    homepage = "https://github.com/changesets/changesets";
+    mainProgram = "changeset";
+    maintainers = with lib.maintainers; [ mdaniels5757 ];
+    license = lib.licenses.mit;
+  };
+})
