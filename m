From: "sntx" <sntx@sntx.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] regexplain: init at 1.0.0
Date: Thu, 09 Jul 2026 10:04:58 +0000
Message-ID: <539929.patch.fbf27639790f@nixpkgs.nixlore.dev>
In-Reply-To: <539929@nixpkgs.nixlore.dev>
References: <539929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539929/commits/fbf27639790f3b3b0c99ffce3e46c19948811f31
X-GitHub-Login: Sntx626
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regexplain: fix `__structuredAttrs` unset
---
 pkgs/by-name/re/regexplain/package.nix | 29 ++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/re/regexplain/package.nix

diff --git a/pkgs/by-name/re/regexplain/package.nix b/pkgs/by-name/re/regexplain/package.nix
new file mode 100644
index 000000000000..21655846c22d
--- /dev/null
+++ b/pkgs/by-name/re/regexplain/package.nix
@@ -0,0 +1,29 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "regexplain";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kapilpokhrel";
+    repo = "regexplain";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UtwRDFUjpgxgY+geAX4xmTYGgH897tKqxkIShzQEhWA=";
+  };
+  cargoHash = "sha256-6kNiF1ZEl25UuGoTrIph0NhJg422OW/dKtgOSYV7zxo=";
+
+  meta = {
+    description = "A terminal UI for explaining and visualizing regular expressions, kindof like regex101.";
+    homepage = "https://github.com/kapilpokhrel/regexplain";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      sntx
+    ];
+    mainProgram = "regexplain";
+  };
+})
