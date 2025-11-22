From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] install-nothing: init at 0.3.0
Date: Sat, 22 Nov 2025 05:48:58 +0000
Message-ID: <463934.patch.2f33bee583a7@nixpkgs.nixlore.dev>
In-Reply-To: <463934@nixpkgs.nixlore.dev>
References: <463934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463934/commits/2f33bee583a77a5379e7b7e1628dc9bd1f68dacc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/install-nothing/package.nix | 35 +++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/in/install-nothing/package.nix

diff --git a/pkgs/by-name/in/install-nothing/package.nix b/pkgs/by-name/in/install-nothing/package.nix
new file mode 100644
index 000000000000..79a2ddc85780
--- /dev/null
+++ b/pkgs/by-name/in/install-nothing/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "install-nothing";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "buyukakyuz";
+    repo = "install-nothing";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Raz6TJ7MqOi4bQE6nN7JJVCVlGZ9v7OZRfaeL+UMx2A=";
+  };
+
+  cargoHash = "sha256-jNjAzMrRUT3MdD7OMfCB0+dKRGPQsT9kBIweTOhJCOc=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal application that simulates installing things but doesn't actually install anything";
+    homepage = "https://github.com/buyukakyuz/install-nothing";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "install-nothing";
+  };
+})
