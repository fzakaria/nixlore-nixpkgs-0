From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jisho: init at 0.2.11
Date: Wed, 30 Sep 2026 06:35:40 +0000
Message-ID: <568507.patch.29d83fe59405@nixpkgs.nixlore.dev>
In-Reply-To: <568507@nixpkgs.nixlore.dev>
References: <568507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568507/commits/29d83fe59405a59f815da51b4b09d53731ec4a86
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jisho/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ji/jisho/package.nix

diff --git a/pkgs/by-name/ji/jisho/package.nix b/pkgs/by-name/ji/jisho/package.nix
new file mode 100644
index 000000000000..9979d0e5869f
--- /dev/null
+++ b/pkgs/by-name/ji/jisho/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "jisho";
+  version = "0.2.11";
+
+  src = fetchFromGitHub {
+    owner = "eagleflo";
+    repo = "jisho";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EU0xJS01DNLleNEiwcs+f9EN6cQRnfxtFKelzPZptRE=";
+  };
+
+  cargoHash = "sha256-pkjLnfkiOitntFJ95RKoh/zGbPMHxv04o70QQV3aSDA=";
+
+  __structuredAttrs = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool & Rust library that provides offline access to JMdict";
+    homepage = "https://github.com/eagleflo/jisho";
+    changelog = "https://github.com/eagleflo/jisho/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kangazero ];
+    mainProgram = "jisho";
+  };
+})
