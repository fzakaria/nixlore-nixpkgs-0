From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cliproxyapi: init at 7.2.146
Date: Wed, 17 Jun 2026 05:52:35 +0000
Message-ID: <532540.patch.764b86297198@nixpkgs.nixlore.dev>
In-Reply-To: <532540@nixpkgs.nixlore.dev>
References: <532540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532540/commits/764b862971987b70b880f3f798226153bdac2ed3
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/cl/cliproxyapi/package.nix | 52 +++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/cl/cliproxyapi/package.nix

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
new file mode 100644
index 000000000000..b91f67173786
--- /dev/null
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "cliproxyapi";
+  version = "7.2.146";
+
+  src = fetchFromGitHub {
+    owner = "router-for-me";
+    repo = "CLIProxyAPI";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6A01jfwnydP5ww+Kr47TS6KHAt05enOiaHc9rYQEswU=";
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
+    mv $out/bin/server $out/bin/cliproxyapi
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Proxy that provides OpenAI/Gemini/Claude/Codex/Grok compatible API interfaces";
+    homepage = "https://github.com/router-for-me/CLIProxyAPI";
+    changelog = "https://github.com/router-for-me/CLIProxyAPI/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anish ];
+    mainProgram = "cliproxyapi";
+  };
+})
