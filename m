From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appsignal-cli: init at 2.2.2
Date: Fri, 13 Nov 2026 02:28:58 +0000
Message-ID: <587473.patch.37a55475f87b@nixpkgs.nixlore.dev>
In-Reply-To: <587473@nixpkgs.nixlore.dev>
References: <587473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587473/commits/37a55475f87b4a7e2c6e1d06ece70e02a3677338
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appsignal-cli/package.nix | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ap/appsignal-cli/package.nix

diff --git a/pkgs/by-name/ap/appsignal-cli/package.nix b/pkgs/by-name/ap/appsignal-cli/package.nix
new file mode 100644
index 000000000000..de6893bd6841
--- /dev/null
+++ b/pkgs/by-name/ap/appsignal-cli/package.nix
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
+  pname = "appsignal-cli";
+  version = "2.2.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "appsignal";
+    repo = "appsignal-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kBcpItLledQionvJsVieJ8L24QTOH4xsx590Dz1GPqw=";
+  };
+
+  cargoHash = "sha256-qAeTranzHa3r1SSugwjvm2tDnO8WB+VvlPa0qGcuSss=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line interface for AppSignal monitoring data";
+    homepage = "https://github.com/appsignal/appsignal-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kirillrdy ];
+    mainProgram = "appsignal-cli";
+  };
+})
