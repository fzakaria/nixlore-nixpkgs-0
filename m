From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mautrix-telegram-go: init at 26.06
Date: Thu, 16 Apr 2026 17:37:56 +0000
Message-ID: <510662.patch.017ac895a3eb@nixpkgs.nixlore.dev>
In-Reply-To: <510662@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662/commits/017ac895a3eb955591a6e9fe30a5ad73c062fd91
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mautrix-telegram-go/package.nix        | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-telegram-go/package.nix

diff --git a/pkgs/by-name/ma/mautrix-telegram-go/package.nix b/pkgs/by-name/ma/mautrix-telegram-go/package.nix
new file mode 100644
index 000000000000..acf277dab09f
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-telegram-go/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  olm,
+  withGoolm ? false,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mautrix-telegram";
+  version = "26.06";
+  tag = "v0.2606.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "telegram";
+    inherit (finalAttrs) tag;
+    hash = "sha256-tKoqtGCkUtCT/SMxRX6LzivGu0p/AM6TPDQoW9plTyE=";
+  };
+
+  vendorHash = "sha256-+VDdJg5RZzMrphJ5SK+YbdENhPiHJpwGY/JqBJewtUo=";
+
+  ldflags = [
+    "-X"
+    "main.Tag=v${finalAttrs.version}"
+  ];
+
+  buildInputs = (lib.optional (!withGoolm) olm) ++ [ stdenv.cc.cc.lib ];
+
+  doCheck = false;
+
+  tags = lib.optional withGoolm "goolm";
+
+  meta = {
+    homepage = "https://github.com/mautrix/telegram";
+    description = "Matrix-Telegram hybrid puppeting/relaybot bridge";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      nyanloutre
+      nickcao
+    ];
+    mainProgram = "mautrix-telegram";
+  };
+})
