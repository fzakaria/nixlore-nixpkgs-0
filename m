From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symposium: init at 0.5.1
Date: Fri, 23 Oct 2026 08:42:12 +0000
Message-ID: <577716.patch.7e732dbd04ca@nixpkgs.nixlore.dev>
In-Reply-To: <577716@nixpkgs.nixlore.dev>
References: <577716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577716/commits/7e732dbd04ca7c75fe756c9b43e081248f45fb1d
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/symposium/package.nix | 58 +++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/sy/symposium/package.nix

diff --git a/pkgs/by-name/sy/symposium/package.nix b/pkgs/by-name/sy/symposium/package.nix
new file mode 100644
index 000000000000..15ded2ba0622
--- /dev/null
+++ b/pkgs/by-name/sy/symposium/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  gitMinimal,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "symposium";
+  version = "0.5.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "symposium-dev";
+    repo = "symposium";
+    tag = "symposium-v${finalAttrs.version}";
+    hash = "sha256-6x5feHW8CoQgf9npimlnY8vqb2MXWkYFlDmj3bR4oOI=";
+  };
+
+  cargoHash = "sha256-oUCglBkQuOUpxJuM67ZACl8Jv5gP42EBbLEOph+IeOA=";
+
+  checkFlags = [
+    # Requires network access
+    "--skip=plugins::tests::check_crate_exists_on_crates_io"
+  ];
+
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^symposium-v([0-9.]+)$" ];
+  };
+
+  meta = {
+    description = "Provides cargo-agents that matches AI coding agent skills, hooks, and MCP servers to a Rust project's dependency graph";
+    homepage = "https://symposium.dev";
+    changelog = "https://github.com/symposium-dev/symposium/blob/symposium-v${finalAttrs.src.rev}/CHANGELOG.md";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
+    maintainers = with lib.maintainers; [
+      johnrtitor
+    ];
+    mainProgram = "cargo-agents";
+  };
+})
