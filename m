From: "Adam Rizkalla" <ajarizzo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-unused-workspace-deps: init at 0.1.0
Date: Thu, 18 Jun 2026 01:25:13 +0000
Message-ID: <532843.patch.133b31f13268@nixpkgs.nixlore.dev>
In-Reply-To: <532843@nixpkgs.nixlore.dev>
References: <532843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532843/commits/133b31f132687d719fe36fbcb4392308991d03cb
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Adam Rizkalla <ajarizzo@gmail.com>
---
 .../cargo-unused-workspace-deps/package.nix   | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-unused-workspace-deps/package.nix

diff --git a/pkgs/by-name/ca/cargo-unused-workspace-deps/package.nix b/pkgs/by-name/ca/cargo-unused-workspace-deps/package.nix
new file mode 100644
index 000000000000..48badca88154
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-unused-workspace-deps/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "cargo-unused-workspace-deps";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "JarredAllen";
+    repo = "cargo-unused-workspace-deps";
+    rev = "82ab3f57d6cc2b9d6dd7f0dd9f20f2b03cc9c9c8";
+    hash = "sha256-7xj4Xh2imvTRXzl6obVjziQqrgJfXZXhdV7hDbeYDTE=";
+  };
+
+  cargoHash = "sha256-KzfOztkLpP658G0J/AFLDh8qsdUNAOQpT4fReQ2fahU=";
+
+  meta = {
+    description = "Cargo tool that detects unused dependencies in workspace manifests";
+    mainProgram = "cargo-unused-workspace-deps";
+    homepage = "https://github.com/JarredAllen/cargo-unused-workspace-deps";
+    license = lib.licenses.gpl3;
+    maintainers = [ ];
+  };
+}
