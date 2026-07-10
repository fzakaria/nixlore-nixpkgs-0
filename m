From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] putzen: init at 3.3.2
Date: Fri, 10 Jul 2026 07:25:47 +0000
Message-ID: <540231.patch.3d610bbd60f0@nixpkgs.nixlore.dev>
In-Reply-To: <540231@nixpkgs.nixlore.dev>
References: <540231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540231/commits/3d610bbd60f0fee53429a2a2b65b4db61f57d4a6
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/putzen/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/pu/putzen/package.nix

diff --git a/pkgs/by-name/pu/putzen/package.nix b/pkgs/by-name/pu/putzen/package.nix
new file mode 100644
index 000000000000..45b0110038e4
--- /dev/null
+++ b/pkgs/by-name/pu/putzen/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "putzen";
+  version = "3.3.2";
+
+  src = fetchFromGitHub {
+    owner = "sassman";
+    repo = "putzen-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OYWsylJo7odN0BCUbM2hrrsiRbvMIapYeSBwCfY0srk=";
+  };
+
+  cargoHash = "sha256-RqTBJCCJnvqujknJp7tK4oXMfBir9McfLaA5dtgYU90=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cleaning helper keeping your disk clean of build and dependency artifacts safely";
+    homepage = "https://github.com/sassman/putzen-rs";
+    changelog = "https://github.com/sassman/putzen-rs/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ adda ];
+    mainProgram = "putzen";
+  };
+})
