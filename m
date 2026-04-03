From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lisette: init at 0.1.2
Date: Fri, 03 Apr 2026 18:08:51 +0000
Message-ID: <506358.patch.e308dc72ca78@nixpkgs.nixlore.dev>
In-Reply-To: <506358@nixpkgs.nixlore.dev>
References: <506358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506358/commits/e308dc72ca7879d099b615a734f3cc8001e0ac55
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lisette/package.nix | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/li/lisette/package.nix

diff --git a/pkgs/by-name/li/lisette/package.nix b/pkgs/by-name/li/lisette/package.nix
new file mode 100644
index 000000000000..7f88c219c2d8
--- /dev/null
+++ b/pkgs/by-name/li/lisette/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  go,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lisette";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "ivov";
+    repo = "lisette";
+    tag = "lisette-v${finalAttrs.version}";
+    hash = "sha256-wUd4LjwbsW5hS2VAbzzq9oDDPLbdXie6JmkuOEBsjmA=";
+  };
+
+  cargoHash = "sha256-E+8eFfftyrIGNfddQqDmmfPpv1FyYg2u00+KKru+B0Y=";
+
+  preCheck = ''
+    export NO_COLOR=true
+  '';
+
+  nativeCheckInputs = [
+    go
+    writableTmpDirAsHomeHook
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Little language inspired by Rust that compiles to Go";
+    homepage = "https://github.com/ivov/lisette";
+    changelog = "https://github.com/ivov/lisette/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "lis";
+  };
+})
