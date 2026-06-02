From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elastic-cli: init at 0.7.0
Date: Tue, 02 Jun 2026 14:29:29 +0000
Message-ID: <527157.patch.4b8e5fc5d9db@nixpkgs.nixlore.dev>
In-Reply-To: <527157@nixpkgs.nixlore.dev>
References: <527157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527157/commits/4b8e5fc5d9db47721e212c76436d3547cc325f06
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Kristoffer Plagborg Bak Sørensen <kristoffer.plagborgbak.soerensen@beumer.com>
---
 pkgs/by-name/el/elastic-cli/package.nix | 59 +++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/el/elastic-cli/package.nix

diff --git a/pkgs/by-name/el/elastic-cli/package.nix b/pkgs/by-name/el/elastic-cli/package.nix
new file mode 100644
index 000000000000..7e41ca882543
--- /dev/null
+++ b/pkgs/by-name/el/elastic-cli/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildNpmPackage,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "elastic-cli";
+  version = "0.7.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "elastic";
+    repo = "cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/w4qEeMgw0EFBe/F4GK+fkoJlj+Bc+IqPYZdmNxkeHw=";
+  };
+
+  npmDepsFetcherVersion = 2;
+  makeCacheWritable = true;
+  dontNpmPrune = true;
+
+  npmDepsHash = "sha256-Av2TT8wZtTKl54Jv7HTFd3S6cv4FqTAC4NhkjqiGSBs=";
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = ''
+    # The workspace packages (@elastic/config-resolver, @elastic/agent-env) are
+    # symlinked into node_modules during the build. npm pack doesn't include the
+    # symlink targets, so we copy the compiled workspace packages into the output
+    # to satisfy the symlinks.
+    cp -r packages $out/lib/node_modules/@elastic/cli/packages
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd elastic \
+      --bash <($out/bin/elastic completion bash) \
+      --fish <($out/bin/elastic completion fish) \
+      --zsh <($out/bin/elastic completion zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Interact with Elasticsearch, Elastic Serverless and Elastic Cloud APIs from the command line";
+    homepage = "https://github.com/elastic/cli";
+    changelog = "https://github.com/elastic/cli/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "elastic";
+    platforms = lib.platforms.all;
+  };
+})
