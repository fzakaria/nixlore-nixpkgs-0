From: "Siphcy" <boxpinton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calcli: init at 0.1.2
Date: Sun, 22 Mar 2026 09:43:06 +0000
Message-ID: <502158.patch.dbfc3aab38ac@nixpkgs.nixlore.dev>
In-Reply-To: <502158@nixpkgs.nixlore.dev>
References: <502158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502158/commits/dbfc3aab38ac0ade3555f7f2c54b552505260407
X-GitHub-Login: Siphcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

calcli: changed package.nix

calcli: init at 0.1.2

calcli: added self to maintainers
---
 pkgs/by-name/ca/calcli/package.nix | 34 ++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ca/calcli/package.nix

diff --git a/pkgs/by-name/ca/calcli/package.nix b/pkgs/by-name/ca/calcli/package.nix
new file mode 100644
index 000000000000..7e5c5094f415
--- /dev/null
+++ b/pkgs/by-name/ca/calcli/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "calcli";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "Siphcy";
+    repo = "calcli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WQHuOzSPrRU/tw1bYZj2JKLTqRyHdSJxtBB89OJ6Q6o=";
+  };
+
+  cargoHash = "sha256-XMpYNeu24cQ9dYpmNYwFqFZ54xx4WcYO2jDq0WpEiSQ=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight TUI scientific calculator with Vi-style keybindings";
+    homepage = "https://github.com/Siphcy/calcli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ siphcy ];
+    mainProgram = "calcli";
+  };
+})
