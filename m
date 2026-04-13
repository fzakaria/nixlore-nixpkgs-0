From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmux-snaglord: init at 0.1.7
Date: Mon, 13 Apr 2026 17:59:17 +0000
Message-ID: <509649.patch.49a75a6b5521@nixpkgs.nixlore.dev>
In-Reply-To: <509649@nixpkgs.nixlore.dev>
References: <509649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509649/commits/49a75a6b5521dc36a84eeac7ebc0c51206b65ae2
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmux-snaglord/package.nix | 29 +++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/tm/tmux-snaglord/package.nix

diff --git a/pkgs/by-name/tm/tmux-snaglord/package.nix b/pkgs/by-name/tm/tmux-snaglord/package.nix
new file mode 100644
index 000000000000..367f4d8d8cc1
--- /dev/null
+++ b/pkgs/by-name/tm/tmux-snaglord/package.nix
@@ -0,0 +1,29 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tmux-snaglord";
+  version = "0.1.7";
+
+  src = fetchFromGitHub {
+    owner = "raine";
+    repo = "tmux-snaglord";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-kWlGvUmYBXbHnVohyWxV9oW5FCXd0HgdD/E9wlHfI4A=";
+  };
+
+  cargoHash = "sha256-QtW83eJ7B63rbgoZAbdmdMLlWm27uT4GfoFo7leFV20=";
+
+  meta = {
+    description = "turn your tmux scrollback into a structured, searchable list of commands and their outputs";
+    homepage = "https://github.com/raine/tmux-snaglord";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      bbigras
+    ];
+    mainProgram = "tmux-snaglord";
+  };
+})
