From: "Armin Mahdilou" <Armin.Mahdilou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agent-marketplace: init at 5.1.1
Date: Wed, 21 Oct 2026 18:40:51 +0000
Message-ID: <576947.patch.07f787e66d95@nixpkgs.nixlore.dev>
In-Reply-To: <576947@nixpkgs.nixlore.dev>
References: <576947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576947/commits/07f787e66d95f9912266e0958e939e8c372144ff
X-GitHub-Login: 1nv0k32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Adyen/agent-marketplace
---
 pkgs/by-name/ag/agent-marketplace/package.nix | 88 +++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/ag/agent-marketplace/package.nix

diff --git a/pkgs/by-name/ag/agent-marketplace/package.nix b/pkgs/by-name/ag/agent-marketplace/package.nix
new file mode 100644
index 000000000000..abdc0ccb5acd
--- /dev/null
+++ b/pkgs/by-name/ag/agent-marketplace/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  buildGo127Module,
+  coreutils,
+  fetchFromGitHub,
+  gitMinimal,
+  installShellFiles,
+  makeWrapper,
+  nix-update-script,
+  stdenv,
+  versionCheckHook,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "agent-marketplace";
+  version = "5.1.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Adyen";
+    repo = "agent-marketplace";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ccwB/sYZEoZPk/2hpbna/YDQBHV+gSK0c7sv0mWP1xI=";
+  };
+
+  vendorHash = "sha256-CUqEU7TOw7Zisu1OUyzNOvkbh89VU+Iya3Bd4oprO7Y=";
+
+  env = {
+    CGO_ENABLED = 0;
+    GOWORK = "off";
+  };
+
+  subPackages = [ "cmd/agent-marketplace" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  nativeCheckInputs = [ gitMinimal ];
+  checkFlags = [ "-short" ];
+
+  preCheck = ''
+    # Tests inspect .gitignore using Git and run shell helpers in an isolated PATH.
+    git init --quiet
+    substituteInPlace cmd/agent-marketplace/process_isolated_test.go \
+      --replace-fail '":/usr/bin:/bin"' '":${lib.makeBinPath [ coreutils ]}"'
+
+    # Match the command resource, not the sandbox's /build path in status output.
+    substituteInPlace cmd/agent-marketplace/status_v4_excludes_test.go \
+      --replace-fail 'strings.Contains(synced, "build")' 'strings.Contains(synced, "command")'
+  '';
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd agent-marketplace \
+      --bash <($out/bin/agent-marketplace completion bash) \
+      --fish <($out/bin/agent-marketplace completion fish) \
+      --zsh <($out/bin/agent-marketplace completion zsh)
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/agent-marketplace \
+      --suffix PATH : ${lib.makeBinPath [ gitMinimal ]}
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Sync shared AI agent resources into AI coding tools";
+    homepage = "https://github.com/Adyen/agent-marketplace";
+    changelog = "https://github.com/Adyen/agent-marketplace/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ _1nv0k32 ];
+    mainProgram = "agent-marketplace";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
