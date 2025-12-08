From: "Nipe Setiawan Harefa" <nipeharefa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliproxyapi: init at 6.5.54
Date: Mon, 08 Dec 2025 13:34:31 +0000
Message-ID: <468983.patch.7aaf3eacb869@nixpkgs.nixlore.dev>
In-Reply-To: <468983@nixpkgs.nixlore.dev>
References: <468983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468983/commits/7aaf3eacb86979cbf50b8b50b83a994d62205727
X-GitHub-Login: nipeharefa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliproxyapi/package.nix | 48 +++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/cl/cliproxyapi/package.nix

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
new file mode 100644
index 000000000000..97ee31fdf64d
--- /dev/null
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -0,0 +1,48 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "cliproxyapi";
+  version = "6.5.54";
+
+  src = fetchFromGitHub {
+    owner = "router-for-me";
+    repo = "CLIProxyAPI";
+    rev = "v${version}";
+    hash = "sha256-eZSNB1d0ytuRICgQ+PJ04Om25Cc8CnnY9CKONhruEro=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-cWiomyc06eeCfjJ4/siPgQnGzd/nxN5qS2FT93qdC9U=";
+
+  postInstall = ''
+    mv $out/bin/server $out/bin/cli-proxy-api
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${version}"
+  ];
+
+  env.CGO_ENABLED = false;
+  subPackages = [ "cmd/server" ];
+  nativeBuildInputs = [ installShellFiles ];
+
+  doCheck = false;
+  doInstallCheck = true;
+
+  meta = {
+    homepage = "https://github.com/router-for-me/CLIProxyAPI";
+    description = "Wrap Gemini CLI, ChatGPT Codex, Claude Code, Qwen Code, iFlow as an OpenAI/Gemini/Claude/Codex compatible API service, allowing you to enjoy the free Gemini 2.5 Pro, GPT 5, Claude, Qwen model through API";
+    maintainers = with lib.maintainers; [
+      nipeharefa
+    ];
+    mainProgram = "cli-proxy-api";
+    license = lib.licenses.mit;
+  };
+}
