From: "Abhishek Adhikari" <abhiayush23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dockmate: init at 0.1.0
Date: Tue, 20 Jan 2026 11:54:51 +0000
Message-ID: <481931.patch.0d4e4d957218@nixpkgs.nixlore.dev>
In-Reply-To: <481931@nixpkgs.nixlore.dev>
References: <481931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481931/commits/0d4e4d957218308045d24ea3beebd260019eaa96
X-GitHub-Login: sith-lord-vader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dockmate/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/do/dockmate/package.nix

diff --git a/pkgs/by-name/do/dockmate/package.nix b/pkgs/by-name/do/dockmate/package.nix
new file mode 100644
index 000000000000..14e1c07d05cd
--- /dev/null
+++ b/pkgs/by-name/do/dockmate/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  dockmate,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "dockmate";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "shubh-io";
+    repo = "DockMate";
+    tag = "v${version}";
+    hash = "sha256-kepv8jY/hddRpJMhwr55k0R8CPBKtifjrGiRxoIUDXw=";
+  };
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  vendorHash = "sha256-/votTA5Rn8beq1PgHpC01D01VjBIwciPVN5eNc8iZRM=";
+
+  # Skip tests that require a Docker daemon or interactive filesystem access,
+  # as these are unavailable in the restricted Nix build sandbox.
+  checkFlags = [
+    "-skip=TestDockerComposeCommandNoFiles|TestDockerComposeCommandSingleFile|TestDockerComposeCommandMultipleFiles|TestWritingToConfigFile"
+  ];
+
+  doInstallCheck = true;
+
+  meta = {
+    changelog = "https://github.com/shubh-io/DockMate/releases/tag/${src.tag}";
+    description = "Terminal-based Docker container manager that actually works";
+    homepage = "https://github.com/shubh-io/DockMate";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      sith-lord-vader
+    ];
+    mainProgram = "dockmate";
+  };
+}
