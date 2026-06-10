From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wikidesk: init at 0.1.2
Date: Wed, 10 Jun 2026 18:08:30 +0000
Message-ID: <530450.patch.6b6682f2414d@nixpkgs.nixlore.dev>
In-Reply-To: <530450@nixpkgs.nixlore.dev>
References: <530450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530450/commits/6b6682f2414ddca72b533807903864d02b166c32
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wikidesk/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/wi/wikidesk/package.nix

diff --git a/pkgs/by-name/wi/wikidesk/package.nix b/pkgs/by-name/wi/wikidesk/package.nix
new file mode 100644
index 000000000000..2bdf58a21294
--- /dev/null
+++ b/pkgs/by-name/wi/wikidesk/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wikidesk";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "ilya-epifanov";
+    repo = "wikidesk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QAAO1duiYYkU1gl0Jq0EjCSe0Rd/l7er1NdQMM69BKk=";
+  };
+
+  cargoHash = "sha256-ISf+v34hBJ7Kizqch82PFzy7+epkOtllyZVbdgh/xBE=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Shared knowledge service for LLM-wiki repositories";
+    homepage = "https://github.com/ilya-epifanov/wikidesk";
+    changelog = "https://github.com/ilya-epifanov/wikidesk/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ ilya-epifanov ];
+    mainProgram = "wikidesk";
+  };
+})
