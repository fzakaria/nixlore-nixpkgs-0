From: "kxyang" <kx.yang.apply@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mihomo-tui: init at 0.2.2
Date: Fri, 16 Jan 2026 04:36:26 +0000
Message-ID: <480592.patch.f4482bbc8fdb@nixpkgs.nixlore.dev>
In-Reply-To: <480592@nixpkgs.nixlore.dev>
References: <480592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480592/commits/f4482bbc8fdbfe0b9eb93b16bfd488799beae9a7
X-GitHub-Login: Oops418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-tui/package.nix | 35 ++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/mi/mihomo-tui/package.nix

diff --git a/pkgs/by-name/mi/mihomo-tui/package.nix b/pkgs/by-name/mi/mihomo-tui/package.nix
new file mode 100644
index 000000000000..cf1f824ab4d9
--- /dev/null
+++ b/pkgs/by-name/mi/mihomo-tui/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mihomo-tui";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "potoo0";
+    repo = "mihomo-tui";
+    rev = "v${version}";
+    hash = "sha256-8gWHExzt6f/enQSqgMUA5Y8fEwr7DXx0KfZw6d6xTp4=";
+  };
+
+  cargoHash = "sha256-NH4AX81kwwIAFlGBfPDBgDdLgKdgfnvYmMVzw9ry9D0=";
+
+  cargoBuildFlags = [ "--locked" ];
+
+  doCheck = false;
+  RUSTFLAGS = "--cfg tokio_unstable";
+
+  meta = {
+    description = "A simple TUI dashboard for monitoring and managing Mihomo via its REST API";
+    homepage = "https://github.com/potoo0/mihomo-tui";
+    changelog = "https://github.com/potoo0/mihomo-tui/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      Oops418
+    ];
+    mainProgram = "mihomo-tui";
+  };
+}
