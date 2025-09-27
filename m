From: "brady444" <16694009+brady444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gdscript-formatter: init at 0.9.1
Date: Sat, 27 Sep 2025 09:21:33 +0000
Message-ID: <446591.patch.e9dc644b6675@nixpkgs.nixlore.dev>
In-Reply-To: <446591@nixpkgs.nixlore.dev>
References: <446591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446591/commits/e9dc644b667519500fb8019756c9874b31bde3e2
X-GitHub-Login: brady444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/gd/gdscript-formatter/package.nix | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/gd/gdscript-formatter/package.nix

diff --git a/pkgs/by-name/gd/gdscript-formatter/package.nix b/pkgs/by-name/gd/gdscript-formatter/package.nix
new file mode 100644
index 000000000000..9905851d941b
--- /dev/null
+++ b/pkgs/by-name/gd/gdscript-formatter/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "gdscript-formatter";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "GDQuest";
+    repo = "GDScript-formatter";
+    tag = version;
+    hash = "sha256-2xbsQUt5jfWEvhOix+WEK9rP7tb2DZ0BX35YqPpdyuc=";
+  };
+
+  cargoHash = "sha256-RqNgPEP/phhobwAl8a3sm5iaiwdTpwdJ8NtnzJPd6uQ=";
+
+  meta = {
+    description = "A fast code formatter for GDScript and Godot 4, written in Rust";
+    homepage = "https://www.gdquest.com/library/gdscript_formatter";
+    license = lib.licenses.mit;
+    mainProgram = "gdscript-formatter";
+    maintainers = with lib.maintainers; [ brady444 ];
+  };
+}
