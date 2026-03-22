From: "Siphcy" <boxpinton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] calcli: init at 0.1.2
Date: Sun, 22 Mar 2026 09:15:59 +0000
Message-ID: <502147.patch.480c1ebd8308@nixpkgs.nixlore.dev>
In-Reply-To: <502147@nixpkgs.nixlore.dev>
References: <502147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502147/commits/480c1ebd8308c56d6a5d2c0068520f1f596b2f9f
X-GitHub-Login: Siphcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calcli/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ca/calcli/package.nix

diff --git a/pkgs/by-name/ca/calcli/package.nix b/pkgs/by-name/ca/calcli/package.nix
new file mode 100644
index 000000000000..6fe0cd4e807a
--- /dev/null
+++ b/pkgs/by-name/ca/calcli/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "calcli";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "Siphcy";
+    repo = "calcli";
+    rev = "v${version}";
+    hash = "sha256-WQHuOzSPrRU/tw1bYZj2JKLTqRyHdSJxtBB89OJ6Q6o=";
+  };
+
+  cargoHash = "sha256-XMpYNeu24cQ9dYpmNYwFqFZ54xx4WcYO2jDq0WpEiSQ=";
+
+  meta = with lib; {
+    description = "A lightweight TUI scientific calculator with Vi-style keybindings";
+    homepage = "https://github.com/Siphcy/calcli";
+    license = licenses.mit;
+    maintainers = [ Siphcy ];
+    mainProgram = "calcli";
+    platforms = platforms.all;
+  };
+}
