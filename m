From: "Gabriel Santos de Souza" <gabriel.santosdesouza@dcomp.ufs.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] any2nix-api: init at 0.1.5
Date: Sat, 17 Oct 2026 17:00:41 +0000
Message-ID: <575331.patch.33dfa12285c2@nixpkgs.nixlore.dev>
In-Reply-To: <575331@nixpkgs.nixlore.dev>
References: <575331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575331/commits/33dfa12285c2e851d4e7a66cc67e220fa692a42b
X-GitHub-Login: gbr-ufs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/any2nix-api/package.nix | 32 +++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/an/any2nix-api/package.nix

diff --git a/pkgs/by-name/an/any2nix-api/package.nix b/pkgs/by-name/an/any2nix-api/package.nix
new file mode 100644
index 000000000000..34eec7f293b7
--- /dev/null
+++ b/pkgs/by-name/an/any2nix-api/package.nix
@@ -0,0 +1,32 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "any2nix-api";
+  version = "0.1.5";
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "gbr-ufs";
+    repo = "any2nix";
+    tag = "${finalAttrs.pname}-v${finalAttrs.version}";
+    hash = "sha256-RfRxb1nSWbrLBt1/Pqu4wcqPlNac94J6GhtwWUzqxYg=";
+  };
+  cargoHash = "sha256-k+7FXcyn5hdW3da9xFMePaZZ90ET3zrq0HtSHgGdS0I=";
+  buildAndTestSubdir = "any2nix-api";
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "JSON-based API for translating from different formats to Nix.";
+    homepage = "https://github.com/gbr-ufs/any2nix";
+    changelog = "https://github.com/gbr-ufs/any2nix/raw/${finalAttrs.pname}-v${finalAttrs.version}/${finalAttrs.pname}/CHANGELOG.md";
+    license = with lib.licenses; [
+      gpl3Plus
+    ];
+    mainProgram = "any2nix-api";
+    maintainers = with lib.maintainers; [
+      gbr-ufs
+    ];
+  };
+})
