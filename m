From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dts-lsp: init at 0.1.5
Date: Thu, 31 Jul 2025 22:53:24 +0000
Message-ID: <429978.patch.108ee18be52d@nixpkgs.nixlore.dev>
In-Reply-To: <429978@nixpkgs.nixlore.dev>
References: <429978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429978/commits/108ee18be52dc0aa642d6e65b58f0b58e7fb4ab9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d9ee2ee84a94479c96007c526e6d0cd54cda65c4)
---
 pkgs/by-name/dt/dts-lsp/package.nix | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/dt/dts-lsp/package.nix

diff --git a/pkgs/by-name/dt/dts-lsp/package.nix b/pkgs/by-name/dt/dts-lsp/package.nix
new file mode 100644
index 000000000000..8e2d8786fd1a
--- /dev/null
+++ b/pkgs/by-name/dt/dts-lsp/package.nix
@@ -0,0 +1,34 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dts-lsp";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "igor-prusov";
+    repo = "dts-lsp";
+    tag = finalAttrs.version;
+    hash = "sha256-8wMY0o8ceVl5UTsSpXf44gbX1ipSuR50cQTRng+MuNk=";
+  };
+
+  cargoHash = "sha256-hZZcu3LaG4kkXJSF0uxHrdPB3YWB3hMv+jrMLMDp2aI=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Language Server for Device Tree Source files";
+    homepage = "https://github.com/igor-prusov/dts-lsp";
+    changelog = "https://github.com/igor-prusov/dts-lsp/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = [ lib.maintainers.jmbaur ];
+    mainProgram = "dts-lsp";
+  };
+})
