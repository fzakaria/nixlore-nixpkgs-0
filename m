From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfswolf: init at 1.2.0
Date: Mon, 31 Aug 2026 08:43:55 +0000
Message-ID: <558298.patch.4804919be478@nixpkgs.nixlore.dev>
In-Reply-To: <558298@nixpkgs.nixlore.dev>
References: <558298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558298/commits/4804919be4783d668f0f8b84b1449a40e88e8635
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NFS security toolkit

https://github.com/StrongWind1/NFSWolf
---
 pkgs/by-name/nf/nfswolf/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/nf/nfswolf/package.nix

diff --git a/pkgs/by-name/nf/nfswolf/package.nix b/pkgs/by-name/nf/nfswolf/package.nix
new file mode 100644
index 000000000000..db0c91400b47
--- /dev/null
+++ b/pkgs/by-name/nf/nfswolf/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nfswolf";
+  version = "1.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "StrongWind1";
+    repo = "NFSWolf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-E46Q9tLMuhPbt51MYnK1VcgjVi2v0LoYwC0iUZXoOTk=";
+  };
+
+  cargoHash = "sha256-PfAw8gTRA8HJcNzJczFgDahhgHJ2bCFguTPR+OqzZ2g=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "NFS security toolkit";
+    homepage = "https://github.com/StrongWind1/NFSWolf";
+    changelog = "https://github.com/StrongWind1/NFSWolf/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "nfswolf";
+  };
+})
