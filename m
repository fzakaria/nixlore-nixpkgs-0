From: "ficaa1" <17272851+ficaa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] micko: init at 0.8.0
Date: Fri, 02 Oct 2026 10:10:53 +0000
Message-ID: <569388.patch.990ba4fb8a4f@nixpkgs.nixlore.dev>
In-Reply-To: <569388@nixpkgs.nixlore.dev>
References: <569388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569388/commits/990ba4fb8a4f9d4e7cfccc7f778bfd1651248727
X-GitHub-Login: ficaa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the Argo Workflows TUI from source, provide runtime commands, and run the upstream Go tests and installed version check.

Assisted-by: Hermes Agent (OpenAI GPT-6.1-sol)
---
 pkgs/by-name/mi/micko/package.nix | 66 +++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/mi/micko/package.nix

diff --git a/pkgs/by-name/mi/micko/package.nix b/pkgs/by-name/mi/micko/package.nix
new file mode 100644
index 000000000000..4e49e9a3183f
--- /dev/null
+++ b/pkgs/by-name/mi/micko/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  runtimeShell,
+  kubectl,
+  xdg-utils,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "micko";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "ficaa1";
+    repo = "micko";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SS5Bjal2/lQ9zmGFlRdyV+vUIVuNd+XRJF/ieVF+56E=";
+  };
+
+  vendorHash = "sha256-Vie8cP+GurJevwwdG1OXPHCeYC6I1CbGhtm75broJwE=";
+
+  subPackages = [ "cmd/micko" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/ficaa1/micko/internal/buildinfo.Commit=e05032b"
+  ];
+
+  postPatch = ''
+    substituteInPlace internal/app/pipe.go \
+      --replace-fail '"/bin/sh"' '"${runtimeShell}"'
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  checkPhase = ''
+    runHook preCheck
+    go test ./...
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/micko \
+      --suffix PATH : ${
+        lib.makeBinPath ([ kubectl ] ++ lib.optionals stdenv.hostPlatform.isLinux [ xdg-utils ])
+      }
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Keyboard-first terminal UI for Argo Workflows";
+    homepage = "https://github.com/ficaa1/micko";
+    changelog = "https://github.com/ficaa1/micko/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ficaa1 ];
+    mainProgram = "micko";
+  };
+})
