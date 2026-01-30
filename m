From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn-zpm: init at 6.0.0-rc.13
Date: Fri, 30 Jan 2026 17:02:55 +0000
Message-ID: <485402.patch.4fed08a424dc@nixpkgs.nixlore.dev>
In-Reply-To: <485402@nixpkgs.nixlore.dev>
References: <485402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485402/commits/4fed08a424dc7768b7d9fb032806dc8f2d75a962
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-zpm/package.nix | 47 ++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ya/yarn-zpm/package.nix

diff --git a/pkgs/by-name/ya/yarn-zpm/package.nix b/pkgs/by-name/ya/yarn-zpm/package.nix
new file mode 100644
index 000000000000..8fa77ca5d160
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-zpm/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "yarn-zpm";
+  version = "6.0.0-rc.13";
+
+  src = fetchFromGitHub {
+    owner = "yarnpkg";
+    repo = "zpm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Mfzy2dmnQWD8B3bYhMnqAic7rv4JS6pzuqGKrrCqCY0=";
+  };
+
+  cargoHash = "sha256-k5lOVe9Ju6BjHswaN7WrzpHgyuOcHTCOEH+ExzUC5lc=";
+
+  cargoBuildFlags = [ "--package=zpm" ];
+  cargoTestFlags = [ "--package=zpm" ];
+
+  # yarn is the Yarn Switch binary (zpm-switch package), yarn-bin is the actual package manager (zpm package)
+  # See https://yarn6.netlify.app/getting-started/#:~:text=You%20can%20bypass%20Yarn%20Switch
+  postInstall = ''
+    mv $out/bin/yarn-bin $out/bin/yarn
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Yarn is an open-source package manager for JavaScript and TypeScript projects";
+    homepage = "https://yarn6.netlify.app";
+    changelog = "https://github.com/yarnpkg/zpm/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [ DimitarNestorov ];
+    mainProgram = "yarn";
+  };
+})
