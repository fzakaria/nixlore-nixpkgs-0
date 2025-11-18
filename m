From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rod: init at 0.1.13
Date: Tue, 18 Nov 2025 10:51:13 +0000
Message-ID: <462856.patch.6054332a9b3d@nixpkgs.nixlore.dev>
In-Reply-To: <462856@nixpkgs.nixlore.dev>
References: <462856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462856/commits/6054332a9b3d7577ac865dbb69ed73ba8fd039bb
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rod/package.nix | 34 +++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ro/rod/package.nix

diff --git a/pkgs/by-name/ro/rod/package.nix b/pkgs/by-name/ro/rod/package.nix
new file mode 100644
index 000000000000..1965e04df95f
--- /dev/null
+++ b/pkgs/by-name/ro/rod/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rod";
+  version = "0.1.13";
+
+  src = fetchFromGitHub {
+    owner = "leiserfg";
+    repo = "rod";
+    tag = finalAttrs.version;
+    hash = "sha256-LwksGhz55CVY6D0IqNHA9OYNB6261xWxwxXxlYN5NQA=";
+  };
+
+  cargoHash = "sha256-vpZOS8PY9fSOVeMGQf8uYZtpUnc3D6a+ZenLmBCfPFg=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for detecting the lightness of the terminal background";
+    homepage = "https://github.com/leiserfg/rod";
+    changelog = "https://github.com/leiserfg/rod/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      leiserfg
+      nekowinston
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
