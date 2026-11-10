From: =?utf-8?q?Hanu=C5=A1_Valenta?= <hanus.valenta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grimatrix: init at 1.0
Date: Tue, 10 Nov 2026 21:24:17 +0000
Message-ID: <586413.patch.d482dc3b14f9@nixpkgs.nixlore.dev>
In-Reply-To: <586413@nixpkgs.nixlore.dev>
References: <586413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586413/commits/d482dc3b14f9e31f75ac305565b9bf3889dc3c79
X-GitHub-Login: b6d5b38e0d7ae6bd0d951815cd92df43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grimatrix/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/gr/grimatrix/package.nix

diff --git a/pkgs/by-name/gr/grimatrix/package.nix b/pkgs/by-name/gr/grimatrix/package.nix
new file mode 100644
index 000000000000..9e2fc79ce738
--- /dev/null
+++ b/pkgs/by-name/gr/grimatrix/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  cmake,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "grimatrix";
+  version = "1.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "b6d5b38e0d7ae6bd0d951815cd92df43";
+    repo = "grimatrix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SwTs9wNKLBHyAgdUrfN288FrAu3wrbjATVJc4UsGTP4=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ ncurses ];
+
+  postPatch = ''
+    substituteInPlace src/main.cpp \
+      --replace-fail "/usr/share/grimatrix/" "$out/share/grimatrix/"
+  '';
+
+  meta = {
+    description = "Warhammer CLI application screen waster inspired by cmatrix";
+    homepage = "https://codeberg.org/b6d5b38e0d7ae6bd0d951815cd92df43/grimatrix";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [ b6d5b38e0d7ae6bd0d951815cd92df43 ];
+    mainProgram = "grimatrix";
+    platforms = lib.platforms.all;
+  };
+})
