From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cliproxyapi: init at 7.2.137
Date: Fri, 21 Aug 2026 11:43:30 +0000
Message-ID: <555033.patch.0619352be3dd@nixpkgs.nixlore.dev>
In-Reply-To: <555033@nixpkgs.nixlore.dev>
References: <555033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555033/commits/0619352be3dd0682a65acb7fdefcc292d093a77c
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.1)
---
 pkgs/by-name/cl/cliproxyapi/package.nix | 62 +++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/cl/cliproxyapi/package.nix

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
new file mode 100644
index 000000000000..f3d48f390233
--- /dev/null
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  nixosTests,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cliproxyapi";
+  version = "7.2.137";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "router-for-me";
+    repo = "CLIProxyAPI";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8YipHopQcbr+mw8c34o8EArgzDJtIXu88fF6PBlGGyU=";
+  };
+
+  vendorHash = "sha256-CrDp7MOr+AwJUhTovklXx3F1yaktQlvD7VYhYSY6VvY=";
+
+  subPackages = [ "cmd/server" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+    "-X main.Commit=v${finalAttrs.version}"
+    "-X main.BuildDate=1970-01-01"
+  ];
+
+  postInstall = ''
+    mv $out/bin/server $out/bin/cli-proxy-api
+    ln -s $out/bin/cli-proxy-api $out/bin/cliproxyapi
+    install -Dm444 config.example.yaml $out/share/doc/cliproxyapi/config.example.yaml
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) cliproxyapi;
+    };
+  };
+
+  meta = {
+    description = "Proxy server providing OpenAI/Gemini/Claude/Codex/Grok compatible API interfaces for CLI models";
+    homepage = "https://github.com/router-for-me/CLIProxyAPI";
+    changelog = "https://github.com/router-for-me/CLIProxyAPI/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rachalaraj ];
+    mainProgram = "cli-proxy-api";
+  };
+})
