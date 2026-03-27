From: "t4min0" <269137166+t4min0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agentgateway: init at 1.0.1
Date: Fri, 27 Mar 2026 12:29:07 +0000
Message-ID: <504081.patch.ec8928ae4780@nixpkgs.nixlore.dev>
In-Reply-To: <504081@nixpkgs.nixlore.dev>
References: <504081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504081/commits/ec8928ae4780f90561257208ae3526b037507dd1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gateway for MCP (Model Context Protocol) and A2A (Agent-to-Agent) protocol
servers. Provides a unified HTTP endpoint that multiplexes and proxies
requests to backend agent protocol servers.

https://github.com/agentgateway/agentgateway/releases/tag/v1.0.1
---
 pkgs/by-name/ag/agentgateway/package.nix | 52 ++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ag/agentgateway/package.nix

diff --git a/pkgs/by-name/ag/agentgateway/package.nix b/pkgs/by-name/ag/agentgateway/package.nix
new file mode 100644
index 000000000000..45de6e37f428
--- /dev/null
+++ b/pkgs/by-name/ag/agentgateway/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "agentgateway";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "agentgateway";
+    repo = "agentgateway";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tHz5NwP2oihOObjG/YEeKYk4VU7Ui9WjK2XDvrf/kaI=";
+  };
+
+  cargoHash = "sha256-bVwPCIs8A7TlPX4phc9w8l1UpiPShRTN7n08aS5MA7U=";
+
+  cargoBuildFlags = [
+    "--package"
+    "agentgateway-app"
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  postPatch = ''
+    patchShebangs tools/report_build_info.sh
+  '';
+
+  env.VERSION = finalAttrs.version;
+
+  # Tests require network access and external services
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Gateway for Model Context Protocol and Agent-to-Agent protocol servers";
+    homepage = "https://github.com/agentgateway/agentgateway";
+    changelog = "https://github.com/agentgateway/agentgateway/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ t4min0 ];
+    mainProgram = "agentgateway";
+  };
+})
