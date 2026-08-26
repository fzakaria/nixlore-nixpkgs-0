From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailcat: init at 0.3.0
Date: Wed, 26 Aug 2026 19:01:28 +0000
Message-ID: <556808.patch.901f5b979290@nixpkgs.nixlore.dev>
In-Reply-To: <556808@nixpkgs.nixlore.dev>
References: <556808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556808/commits/901f5b9792906772f8531002832bd52d3bb8f94e
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5)
---
 pkgs/by-name/ta/tailcat/package.nix | 49 +++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ta/tailcat/package.nix

diff --git a/pkgs/by-name/ta/tailcat/package.nix b/pkgs/by-name/ta/tailcat/package.nix
new file mode 100644
index 000000000000..9de62bc53042
--- /dev/null
+++ b/pkgs/by-name/ta/tailcat/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tailcat";
+  version = "0.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tailscale";
+    repo = "tailcat";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EwjhZzovODhW4seO3FToPLiAV+YwVbrX/u93RfbWMZ4=";
+  };
+
+  vendorHash = "sha256-3uVUHATnd2s+Axdq06/xAQ2IbzJZfP1yQ/nEopgckq0=";
+
+  subPackages = [ "cmd/tailcat" ];
+
+  ldflags = [
+    "-s"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
+  env.CGO_ENABLED = "0";
+
+  __darwinAllowLocalNetworking = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Like netcat, but over Tailscale's data plane, without Tailscale's control plane";
+    homepage = "https://github.com/tailscale/tailcat";
+    changelog = "https://github.com/tailscale/tailcat/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sophronesis ];
+    mainProgram = "tailcat";
+  };
+})
