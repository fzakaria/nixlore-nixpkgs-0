From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stackwhere: init at 0.3.2
Date: Sun, 30 Aug 2026 13:40:37 +0000
Message-ID: <558030.patch.d6f7d55a02fa@nixpkgs.nixlore.dev>
In-Reply-To: <558030@nixpkgs.nixlore.dev>
References: <558030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558030/commits/d6f7d55a02faba40854e271407fd52a224dd9b76
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stackwhere/package.nix | 46 ++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/st/stackwhere/package.nix

diff --git a/pkgs/by-name/st/stackwhere/package.nix b/pkgs/by-name/st/stackwhere/package.nix
new file mode 100644
index 000000000000..e16b7beec313
--- /dev/null
+++ b/pkgs/by-name/st/stackwhere/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "stackwhere";
+  version = "0.3.2";
+
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "cilium";
+    repo = "stackwhere";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g1CnWA8WNRHaGXMm+Ksi3AnkFJCy9/bjQbhYjrOlu1M=";
+  };
+
+  vendorHash = "sha256-J2X1uTkRtmdmo8Fxxql6Nu84F6MarWHFTopavUPL+RU=";
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.version}"
+    "-X=main.date=1970-01-01T00:00:00Z"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for exploring where BPF stack usage comes from";
+    homepage = "https://github.com/cilium/stackwhere";
+    changelog = "https://github.com/cilium/stackwhere/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ stepbrobd ];
+    mainProgram = "stackwhere";
+  };
+})
