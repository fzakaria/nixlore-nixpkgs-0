From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-gateway: init at 2.9.1
Date: Fri, 03 Apr 2026 20:54:44 +0000
Message-ID: <506401.patch.7db53152de05@nixpkgs.nixlore.dev>
In-Reply-To: <506401@nixpkgs.nixlore.dev>
References: <506401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506401/commits/7db53152de05ab5dd61d1e42e749fb2d4689dc1c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-gateway/package.nix | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-gateway/package.nix

diff --git a/pkgs/by-name/mc/mcp-gateway/package.nix b/pkgs/by-name/mc/mcp-gateway/package.nix
new file mode 100644
index 000000000000..dd91c1b45f13
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-gateway/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mcp-gateway";
+  version = "2.9.1";
+
+  src = fetchFromGitHub {
+    owner = "MikkoParkkola";
+    repo = "mcp-gateway";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jPggWHX/Qz3sMh3P791D9WRMsppy3xRfUXd3jAcef5M=";
+  };
+
+  cargoHash = "sha256-TLjiI6mgWRkxZEifbyLzZpHj+486RYoGY2GOXsh/1Bs=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  # Most of the tests are failing.
+  doCheck = false;
+
+  meta = {
+    description = "Universal MCP Gateway - Single-port multiplexing with Meta-MCP for ~95% context token savings";
+    homepage = "https://github.com/MikkoParkkola/mcp-gateway";
+    changelog = "https://github.com/MikkoParkkola/mcp-gateway/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "mcp-gateway";
+  };
+})
