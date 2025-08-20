From: "Tyler Langlois" <tjl@byu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nirius: init at 0.4.3
Date: Wed, 20 Aug 2025 04:43:35 +0000
Message-ID: <435170.patch.21d9c45bbba5@nixpkgs.nixlore.dev>
In-Reply-To: <435170@nixpkgs.nixlore.dev>
References: <435170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435170/commits/21d9c45bbba5e3f8b5ddaf4a4da243559531ce4a
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nirius/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ni/nirius/package.nix

diff --git a/pkgs/by-name/ni/nirius/package.nix b/pkgs/by-name/ni/nirius/package.nix
new file mode 100644
index 000000000000..4965b3e69558
--- /dev/null
+++ b/pkgs/by-name/ni/nirius/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromSourcehut,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nirius";
+  version = "0.4.3";
+
+  src = fetchFromSourcehut {
+    owner = "~tsdh";
+    repo = "nirius";
+    rev = "nirius-${version}";
+    hash = "sha256-JAoKuM+A9AO1erhpWIYKq8lWjRAYjDKqxf1r/Fu2IAM=";
+  };
+
+  cargoHash = "sha256-btau5IVJ4PWK65eU1F7cmUzF4MOj8FEc4p8KhHg03QQ=";
+
+  meta = {
+    description = "Utility commands for the niri wayland compositor";
+    mainProgram = "nirius";
+    homepage = "https://git.sr.ht/~tsdh/nirius";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ tylerjl ];
+    platforms = lib.platforms.linux;
+  };
+}
