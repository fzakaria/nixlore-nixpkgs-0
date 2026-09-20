From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brutecraber: init at 0.9.0
Date: Sun, 20 Sep 2026 00:11:56 +0000
Message-ID: <565078.patch.271d13d5bf5c@nixpkgs.nixlore.dev>
In-Reply-To: <565078@nixpkgs.nixlore.dev>
References: <565078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565078/commits/271d13d5bf5c26c6d08dac9f312c6e943e7e8c8f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hash cracker

https://github.com/Erikgavs/brutecraber
---
 pkgs/by-name/br/brutecraber/package.nix | 40 +++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/br/brutecraber/package.nix

diff --git a/pkgs/by-name/br/brutecraber/package.nix b/pkgs/by-name/br/brutecraber/package.nix
new file mode 100644
index 000000000000..9fb26b983837
--- /dev/null
+++ b/pkgs/by-name/br/brutecraber/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  ocl-icd,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "brutecraber";
+  version = "0.9.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Erikgavs";
+    repo = "brutecraber";
+    tag = finalAttrs.version;
+    hash = "sha256-rTSusRTh+7pPnKdhfyLMAFhsFcQkfFlYUxRJeulv0Ho=";
+  };
+
+  cargoHash = "sha256-b+LrTAW21To7UZC+Rh3NkDGDCrXgiOHUkhE7OFJsBHs=";
+
+  buildInputs = [ ocl-icd ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Hash cracker";
+    homepage = "https://github.com/Erikgavs/brutecraber";
+    changelog = "https://github.com/Erikgavs/brutecraber/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "brutecraber";
+  };
+})
