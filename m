From: "imApeki" <iamapeki9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] snake: init at 0.1.0
Date: Fri, 13 Mar 2026 18:23:23 +0000
Message-ID: <499637.patch.3d5bc92de55e@nixpkgs.nixlore.dev>
In-Reply-To: <499637@nixpkgs.nixlore.dev>
References: <499637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499637/commits/3d5bc92de55e43cce138758c90b676bb85bec35d
X-GitHub-Login: imApeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snake/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/sn/snake/package.nix

diff --git a/pkgs/by-name/sn/snake/package.nix b/pkgs/by-name/sn/snake/package.nix
new file mode 100644
index 000000000000..ed254a7aa6ca
--- /dev/null
+++ b/pkgs/by-name/sn/snake/package.nix
@@ -0,0 +1,30 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "snake";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "imApeki";
+    repo = "snake";
+    tag = "v${version}";
+    hash = "sha256-K334XuyOA6bQ10gNW56dWYRxLkfwj2wcx0Cue8tNd/U=";
+  };
+
+  cargoHash = "sha256-z5EHky1BqLOIolTYOKTEPMKq83fs4+SYODjpI/l9FYk=";
+
+  meta = {
+    description = "TUI snake game with menu, highscores, obstacles and adaptive terminal size";
+    longDescription = ''
+      A terminal snake game featuring an animated main menu, persistent
+      highscores, periodic obstacles, adaptive field size that adjusts to your
+      terminal dimensions, and support for any keyboard layout (QWERTY,
+      ЙЦУКЕН, QWERTZ, AZERTY, etc.).
+    '';
+    homepage = "https://github.com/imApeki/snake"\;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ imApeki ];
+    mainProgram = "snake";
+    platforms = lib.platforms.unix;
+  };
+}
