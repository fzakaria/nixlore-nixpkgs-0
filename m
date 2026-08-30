From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crw: init at 0.32.0
Date: Sun, 30 Aug 2026 09:51:06 +0000
Message-ID: <557955.patch.4c23ad8f3993@nixpkgs.nixlore.dev>
In-Reply-To: <557955@nixpkgs.nixlore.dev>
References: <557955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557955/commits/4c23ad8f399384a822e36d7089ec24c980e1743e
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastcrw/package.nix | 72 +++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastcrw/package.nix

diff --git a/pkgs/by-name/fa/fastcrw/package.nix b/pkgs/by-name/fa/fastcrw/package.nix
new file mode 100644
index 000000000000..c66b201f0e0c
--- /dev/null
+++ b/pkgs/by-name/fa/fastcrw/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cacert,
+  cmake,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fastcrw";
+  version = "0.32.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "us";
+    repo = "crw";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zk8xjKPPifNiHqx/B01ZG3r9xgoG1p1D1M7LhQoHD5Y=";
+  };
+
+  cargoHash = "sha256-yVh3B9Xl5yB9YWG0+lDOudnD1qi2VpAWBnItFZiRr3c=";
+
+  # aws-lc-sys drives its C build through cmake and generates its bindings.
+  nativeBuildInputs = [
+    cmake
+    rustPlatform.bindgenHook
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  # The crw-cli journeys drive the built binary against local mock servers, but
+  # rustls still refuses to construct a client without a system trust store.
+  nativeCheckInputs = [ cacert ];
+
+  cargoTestFlags = [ "--no-fail-fast" ];
+
+  checkFlags = [
+    # Dials a blackhole address to assert the error is a connect-phase timeout;
+    # the sandbox has no route at all, so it fails fast as "network unreachable".
+    "--skip=http_only::tests::connection_failure_catches_connect_timeout"
+
+    # The SSRF guard resolves the destination before a request is accepted, so
+    # in the sandbox these get "DNS resolution failed" instead of the response
+    # they assert on. CRW_ALLOW_LOOPBACK_FOR_TESTS=1 skips the resolve, but it
+    # is read process-wide and would neuter the SSRF tests in the same run.
+    "--skip=crawl_concurrent_start_unique_ids"
+    "--skip=crawl_concurrent_status_no_deadlock"
+    "--skip=crawl_start_returns_job_id"
+    "--skip=crawl_with_renderer_auto_accepted"
+    "--skip=crawl_with_renderer_unavailable_returns_400"
+    "--skip=mcp_crw_crawl_renderer_unavailable_returns_tool_error"
+    "--skip=scrape_with_renderer_unavailable_returns_400"
+    "--skip=v2_extract_blank_system_prompt_is_tolerated"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Web scraper, crawler and search API with an MCP server for AI agents";
+    homepage = "https://github.com/us/crw";
+    changelog = "https://github.com/us/crw/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ happysalada ];
+    mainProgram = "crw";
+  };
+})
