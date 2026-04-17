From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] json-sort: init at 0.1.1
Date: Fri, 17 Apr 2026 10:08:31 +0000
Message-ID: <510842.patch.c86aa6ed9b35@nixpkgs.nixlore.dev>
In-Reply-To: <510842@nixpkgs.nixlore.dev>
References: <510842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510842/commits/c86aa6ed9b35494da42432aa9ab576743780075f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-sort/package.nix | 39 +++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/js/json-sort/package.nix

diff --git a/pkgs/by-name/js/json-sort/package.nix b/pkgs/by-name/js/json-sort/package.nix
new file mode 100644
index 000000000000..2639120b95d1
--- /dev/null
+++ b/pkgs/by-name/js/json-sort/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "json-sort";
+  version = "0.1.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "drupol";
+    repo = "json-sort";
+    tag = finalAttrs.version;
+    hash = "sha256-U88bP1jVk5imwvSSxN16yaelzq1OhztgUA3MK4FbGnY=";
+  };
+
+  cargoHash = "sha256-jnuy00eE0/AaZXURjGRt7WPTLcVY4Hl45AuoR04gqRY=";
+
+  dontUseCargoParallelTests = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool to sort JSON object keys in-place, preserving formatting and comments";
+    homepage = "https://github.com/drupol/json-sort";
+    license = lib.licenses.eupl12;
+    mainProgram = "json-sort";
+    maintainers = with lib.maintainers; [ drupol ];
+    platforms = lib.platforms.all;
+  };
+})
