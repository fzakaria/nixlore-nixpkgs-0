From: "ozozka" <ozkaya.ogzhn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spectral: init at 2.005
Date: Mon, 28 Sep 2026 13:54:03 +0000
Message-ID: <567879.patch.74636274b868@nixpkgs.nixlore.dev>
In-Reply-To: <567879@nixpkgs.nixlore.dev>
References: <567879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567879/commits/74636274b868585222262fdf0453162f10010605
X-GitHub-Login: ozozka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spectral/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/sp/spectral/package.nix

diff --git a/pkgs/by-name/sp/spectral/package.nix b/pkgs/by-name/sp/spectral/package.nix
new file mode 100644
index 000000000000..54b10605dde0
--- /dev/null
+++ b/pkgs/by-name/sp/spectral/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "spectral";
+  version = "2.005";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "productiontype";
+    repo = "Spectral";
+    rev = "e1179c4fc05c1ba7efd40038e203312b4c90c376";
+    hash = "sha256-hoihZUeY8JC0pCnLfTwBAoX1OiTKyG/4B4XeXyc3iVg=";
+  };
+
+  nativeBuildInputs = [ installFonts ];
+
+  meta = {
+    homepage = "https://github.com/productiontype/Spectral/";
+    description = "Serif typeface designed for text-rich, screen-first environments";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ozozka ];
+  };
+}
