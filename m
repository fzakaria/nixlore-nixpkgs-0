From: "Pasquale Di Maria" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dirge: init at 0.10.0
Date: Fri, 19 Jun 2026 00:22:51 +0000
Message-ID: <533149.patch.792ade30e751@nixpkgs.nixlore.dev>
In-Reply-To: <533149@nixpkgs.nixlore.dev>
References: <533149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533149/commits/792ade30e75102c23119de9052cd382de8670ce6
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dirge/package.nix | 49 +++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/di/dirge/package.nix

diff --git a/pkgs/by-name/di/dirge/package.nix b/pkgs/by-name/di/dirge/package.nix
new file mode 100644
index 000000000000..80cf32f7d591
--- /dev/null
+++ b/pkgs/by-name/di/dirge/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  gcc,
+  binutils,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dirge";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "dirge-code";
+    repo = "dirge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ctUTeJr+M9RrWIlRyVqPtcAeaLVOU9/0CaoYi+DLKNs=";
+  };
+
+  cargoHash = "sha256-/pux5r91yR22zAnb0VTnWQV98hBj3rMhFhddN+vh5dw=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    gcc
+    binutils
+  ];
+
+  buildInputs = [
+    sqlite
+  ];
+
+  # needs both of the following to compile
+  RUSTFLAGS = "-C linker=${gcc}/bin/gcc";
+  doCheck = false;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Dynamic Intent Resolution Grounding Engine";
+    homepage = "https://github.com/dirge-code/dirge";
+    changelog = "https://github.com/dirge-code/dirge/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ pasqui23 ];
+    mainProgram = "dirge";
+  };
+})
