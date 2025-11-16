From: "Leon Schumacher" <leonsch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] rusthound-ce: init at 2.4.4
Date: Sun, 16 Nov 2025 19:52:19 +0000
Message-ID: <462340.patch.dee210fef9fb@nixpkgs.nixlore.dev>
In-Reply-To: <462340@nixpkgs.nixlore.dev>
References: <462340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462340/commits/dee210fef9fbdb1ab58b53f575a31db24d2c1c1a
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusthound-ce/package.nix | 44 ++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ru/rusthound-ce/package.nix

diff --git a/pkgs/by-name/ru/rusthound-ce/package.nix b/pkgs/by-name/ru/rusthound-ce/package.nix
new file mode 100644
index 000000000000..a276f6b342f1
--- /dev/null
+++ b/pkgs/by-name/ru/rusthound-ce/package.nix
@@ -0,0 +1,44 @@
+{
+  fetchCrate,
+  lib,
+  libkrb5,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rusthound-ce";
+  version = "2.4.4";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-WkqelaUTg6GoCoZa/DB5o40Cpfh9iAS0qrSgVwnMrHM=";
+  };
+
+  cargoHash = "sha256-LLq9Nzx/0UgGPQSPUVFpRmEpRBZwUJIaAKdM5j+mvCI=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    libkrb5
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Active Directory data ingestor for BloodHound Community Edition written in Rust";
+    homepage = "https://github.com/g0h4n/RustHound-CE";
+    changelog = "https://github.com/g0h4n/RustHound-CE/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.eleonora ];
+    mainProgram = "rusthound-ce";
+  };
+})
