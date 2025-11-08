From: "pengwius" <pengwius@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] telegram-delete-all-messages: init at 0.0.2
Date: Sat, 08 Nov 2025 14:13:09 +0000
Message-ID: <459764.patch.eba382e248bb@nixpkgs.nixlore.dev>
In-Reply-To: <459764@nixpkgs.nixlore.dev>
References: <459764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459764/commits/eba382e248bbc375ea925c9c8c6486d661b503a0
X-GitHub-Login: pengwius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram-delete-all-messages/package.nix  | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/te/telegram-delete-all-messages/package.nix

diff --git a/pkgs/by-name/te/telegram-delete-all-messages/package.nix b/pkgs/by-name/te/telegram-delete-all-messages/package.nix
new file mode 100644
index 000000000000..78efea8eb91b
--- /dev/null
+++ b/pkgs/by-name/te/telegram-delete-all-messages/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "telegram-delete-all-messages";
+  version = "0.0.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pengwius";
+    repo = "telegram-delete-all-messages";
+    tag = "v${version}";
+    hash = "sha256-lcjE0q24qO72U/htxJvMncrU8o7qnP20MwqVRlChW5U=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    telethon
+    cryptg
+    qrcode
+  ];
+
+  doCheck = false;
+  buildPhase = "true";
+
+  format = "other";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D cleaner.py $out/bin/${meta.mainProgram}
+
+    runHook PostInstall
+  '';
+
+  meta = {
+    description = "Delete your Telegram messages in supergroups";
+    homepage = "https://github.com/pengwius/telegram-delete-all-messages";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ pengwius ];
+    mainProgram = "telegram-delete-all-messages";
+  };
+}
