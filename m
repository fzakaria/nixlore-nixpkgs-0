From: "gl1tchxd" <contact@gl1tchxd.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tetro-tui: init at 3.6.1
Date: Tue, 24 Feb 2026 10:57:05 +0000
Message-ID: <493620.patch.53b7c86bdad5@nixpkgs.nixlore.dev>
In-Reply-To: <493620@nixpkgs.nixlore.dev>
References: <493620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493620/commits/53b7c86bdad529f75bcd1943f7fb991ddbe9bc7c
X-GitHub-Login: gl1tchxd-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetro-tui/package.nix | 53 +++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/te/tetro-tui/package.nix

diff --git a/pkgs/by-name/te/tetro-tui/package.nix b/pkgs/by-name/te/tetro-tui/package.nix
new file mode 100644
index 000000000000..438034625972
--- /dev/null
+++ b/pkgs/by-name/te/tetro-tui/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  makeDesktopItem,
+  copyDesktopItems,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tetro-tui";
+  version = "3.6.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Strophox";
+    repo = "tetro-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i/d+i6E0ClMAAjC6zB9Lt26LYEcjvR01MCzGne2EXNQ=";
+  };
+
+  cargoHash = "sha256-LTHokF9T7nRvvzfQWSL9igTHmvV+w40Pm4z/i0y7goA=";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "tetro-tui";
+      desktopName = "Tetro TUI";
+      exec = "tetro-tui";
+      terminal = true;
+      comment = "Cross-platform terminal game where tetrominos fall and stack";
+      categories = [
+        "Game"
+        "ArcadeGame"
+      ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cross-platform terminal game where tetrominos fall and stack";
+    homepage = "https://github.com/Strophox/tetro-tui";
+    changelog = "https://github.com/Strophox/tetro-tui/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ gl1tchxd ];
+    mainProgram = "tetro-tui";
+  };
+})
