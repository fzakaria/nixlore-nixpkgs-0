From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tokscale: init at 2.0.26
Date: Thu, 16 Apr 2026 06:37:09 +0000
Message-ID: <510494.patch.ce161a97cd88@nixpkgs.nixlore.dev>
In-Reply-To: <510494@nixpkgs.nixlore.dev>
References: <510494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510494/commits/ce161a97cd88a2f7b91dba4e0f0731a3ce0218d7
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tokscale/package.nix | 62 ++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/to/tokscale/package.nix

diff --git a/pkgs/by-name/to/tokscale/package.nix b/pkgs/by-name/to/tokscale/package.nix
new file mode 100644
index 000000000000..737180372cc4
--- /dev/null
+++ b/pkgs/by-name/to/tokscale/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  sqlite,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tokscale";
+  version = "2.0.26";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "junhoyeo";
+    repo = "tokscale";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MxRtawDzPX9cW09Ju+Jc0O6eiJ+b58bQREBoom+qVpA=";
+  };
+
+  cargoHash = "sha256-j/tenWrBcUux3X/aQSmrdigLcRonChIL2e5IyInZhY4=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    sqlite
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  checkFlags = [
+    # Tries to make network requests to other hosts
+    "--skip=test_graph_single_day_filter_uses_local_timezone_boundaries"
+    "--skip=test_pricing_command_json"
+    "--skip=test_pricing_command_success"
+    "--skip=test_pricing_command_with_provider"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool for tracking token usage from various agentic coding tools like Claude Code and OpenCode etc.";
+    downloadPage = "https://github.com/junhoyeo/tokscale";
+    homepage = "https://tokscale.ai";
+    changelog = "https://github.com/junhoyeo/tokscale/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "tokscale";
+  };
+})
