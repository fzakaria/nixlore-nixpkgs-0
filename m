From: "Filip Myslinski" <filipmyslinski2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vo1ded-panel: init at 1.0.0
Date: Wed, 17 Sep 2025 19:35:45 +0000
Message-ID: <443840.patch.dfcffff83333@nixpkgs.nixlore.dev>
In-Reply-To: <443840@nixpkgs.nixlore.dev>
References: <443840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443840/commits/dfcffff83333641141a6bb14a7d2352d75f7248f
X-GitHub-Login: Vo1dSh4d0w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/vo1ded-panel/package.nix | 33 ++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/vo/vo1ded-panel/package.nix

diff --git a/pkgs/by-name/vo/vo1ded-panel/package.nix b/pkgs/by-name/vo/vo1ded-panel/package.nix
new file mode 100644
index 000000000000..8545d9206873
--- /dev/null
+++ b/pkgs/by-name/vo/vo1ded-panel/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  ags,
+  astal,
+  fetchFromGitHub,
+}:
+ags.bundle {
+  pname = "vo1ded-panel";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Vo1dSh4d0w";
+    repo = "vo1ded-panel";
+    rev = "3fabccbb55836a6779ce3b690214c26c5720bda4";
+    hash = "sha256-9A/hK1iS11No6kqwnOsz9w5/9k5i/rCQ9299YI8V9SE=";
+  };
+
+  strictDeps = true;
+  dependencies = [
+    astal.hyprland
+    astal.tray
+    astal.wireplumber
+  ];
+
+  meta = {
+    homepage = "https://github.com/Vo1dSh4d0w/vo1ded-panel";
+    description = "Simple shell for Hyprland made with ags";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vo1dsh4d0w ];
+    mainProgram = "vo1ded-panel";
+    platforms = lib.platforms.linux;
+  };
+}
