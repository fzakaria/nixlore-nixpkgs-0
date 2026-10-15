From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envoy-gateway: init at 1.9.2
Date: Thu, 15 Oct 2026 04:46:47 +0000
Message-ID: <574248.patch.734d202c00c7@nixpkgs.nixlore.dev>
In-Reply-To: <574248@nixpkgs.nixlore.dev>
References: <574248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574248/commits/734d202c00c7de7b83bba64a1d6c892999d39078
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/en/envoy-gateway/package.nix | 45 +++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/en/envoy-gateway/package.nix

diff --git a/pkgs/by-name/en/envoy-gateway/package.nix b/pkgs/by-name/en/envoy-gateway/package.nix
new file mode 100644
index 000000000000..88d095b17a2d
--- /dev/null
+++ b/pkgs/by-name/en/envoy-gateway/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "envoy-gateway";
+  version = "1.9.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "envoyproxy";
+    repo = "gateway";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ujYgHKsXyUvq7fbq44QMvJwRopJpMQy3A2zEgTeQYNY=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-bKwwecHenIx1GQi8IthZKM3QxRetPXdlzDzv+d3jDl0=";
+
+  subPackages = [ "cmd/envoy-gateway" ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-X github.com/envoyproxy/gateway/internal/cmd/version.envoyGatewayVersion=v${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Kubernetes controller that manages Envoy Proxy as an application gateway";
+    homepage = "https://gateway.envoyproxy.io";
+    changelog = "https://github.com/envoyproxy/gateway/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "envoy-gateway";
+  };
+})
