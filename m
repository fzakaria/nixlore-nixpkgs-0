From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsoff: init at 0.1.5
Date: Thu, 20 Aug 2026 07:28:22 +0000
Message-ID: <554619.patch.91630a0ac89d@nixpkgs.nixlore.dev>
In-Reply-To: <554619@nixpkgs.nixlore.dev>
References: <554619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554619/commits/91630a0ac89dc7e7c44086a3943315090d481437
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/yutat23/lsoff

Assisted-by: nix-init
---
 pkgs/by-name/ls/lsoff/package.nix | 39 +++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ls/lsoff/package.nix

diff --git a/pkgs/by-name/ls/lsoff/package.nix b/pkgs/by-name/ls/lsoff/package.nix
new file mode 100644
index 000000000000..d3998e44ac34
--- /dev/null
+++ b/pkgs/by-name/ls/lsoff/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "lsoff";
+  version = "0.1.5";
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "yutat23";
+    repo = "lsoff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YG8p0GcGSc1DprohvAE8iR+k1lExGTl6IXc5bOJThQE=";
+  };
+
+  vendorHash = "sha256-IQJQwWWL7fRbfA+u92yv7oV5LYuhu8BW4DGTlHHwXs4=";
+
+  ldflags = [ "-s" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI / TUI that lists listening TCP/UDP ports";
+    homepage = "https://github.com/yutat23/lsoff";
+    changelog = "https://github.com/yutat23/lsoff/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "lsoff";
+  };
+})
