From: "xaltsc" <hey+dev@xaltsc.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kbd-ergol: init at version 0-unstable-2026-07-03 (#5111b8c90c)
Date: Tue, 07 Jul 2026 20:50:21 +0000
Message-ID: <539383.patch.6748056585c3@nixpkgs.nixlore.dev>
In-Reply-To: <539383@nixpkgs.nixlore.dev>
References: <539383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539383/commits/6748056585c343fe250dd047e4bf1c6a1f3686cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5f7906a92e30a85c28f69b6d3004342450df15bc)
---
 pkgs/by-name/kb/kbd-ergol/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/kb/kbd-ergol/package.nix

diff --git a/pkgs/by-name/kb/kbd-ergol/package.nix b/pkgs/by-name/kb/kbd-ergol/package.nix
new file mode 100644
index 000000000000..f9255edd8727
--- /dev/null
+++ b/pkgs/by-name/kb/kbd-ergol/package.nix
@@ -0,0 +1,36 @@
+{
+  stdenv,
+  fetchFromCodeberg,
+  lib,
+  nix-update-script,
+}:
+stdenv.mkDerivation {
+  pname = "kbd-ergol";
+  version = "0-unstable-2026-07-03";
+
+  src = fetchFromCodeberg {
+    owner = "Alerymin";
+    repo = "kbd-ergol";
+    rev = "5111b8c90cee7daddb6c49115ba1ca665b2102ab";
+    hash = "sha256-kkxsTFNXGO8dly8r/EQyKL/JWZC4hUnq67rHChhwmkU=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # console.nix expects keymaps to be under /share/keymaps
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace "/usr/share/kbd/" "$out/share/"
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Ergo-L layout in keymap format for linux console";
+    homepage = "https://codeberg.org/Alerymin/kbd-ergol";
+    maintainers = with lib.maintainers; [ xaltsc ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.wtfpl;
+  };
+}
