From: "Wu, Zhenyu" <wuzhenyu@ustc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lumis: init at 0.9.1
Date: Sun, 27 Sep 2026 16:19:04 +0000
Message-ID: <567546.patch.2f9f76c8c5da@nixpkgs.nixlore.dev>
In-Reply-To: <567546@nixpkgs.nixlore.dev>
References: <567546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567546/commits/2f9f76c8c5da7f33ec9cbb44b6a13a89d95cd862
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lumis/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/lu/lumis/package.nix

diff --git a/pkgs/by-name/lu/lumis/package.nix b/pkgs/by-name/lu/lumis/package.nix
new file mode 100644
index 000000000000..0f085ce7069c
--- /dev/null
+++ b/pkgs/by-name/lu/lumis/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  clang,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lumis";
+  version = "0.9.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "leandrocp";
+    repo = "lumis";
+    rev = "hex-lumis/v${finalAttrs.version}";
+    hash = "sha256-xdBCa0KiNPLAFS0frykyk/k29WsHdVWoQ0G+ExG8W/E=";
+  };
+
+  cargoHash = "sha256-uvWlpfdz0iZ2PTNC5HevrvFOq+MQU2Va9HhjTX7elR8=";
+
+  cargoBuildFlags = [
+    "--package"
+    "lumis-cli"
+  ];
+
+  doCheck = false;
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ clang ];
+
+  meta = with lib; {
+    description = "Syntax Highlighter CLI powered by Tree-sitter and Neovim themes";
+    homepage = "https://lumis.sh";
+    changelog = "https://github.com/leandrocp/lumis/releases/tag/hex-lumis/v${finalAttrs.version}";
+    license = with licenses; [ mit ];
+    mainProgram = "lumis";
+    maintainers = with maintainers; [ Freed-Wu ];
+    platforms = with platforms; all;
+  };
+})
