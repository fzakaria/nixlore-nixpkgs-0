From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] komikaze: init at 0-unstable-2000-09-23
Date: Wed, 05 Nov 2025 04:24:32 +0000
Message-ID: <458716.patch.868d79e1cc2d@nixpkgs.nixlore.dev>
In-Reply-To: <458716@nixpkgs.nixlore.dev>
References: <458716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458716/commits/868d79e1cc2dc4d2d7f34bd87906746b80b16111
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komikaze/package.nix | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ko/komikaze/package.nix

diff --git a/pkgs/by-name/ko/komikaze/package.nix b/pkgs/by-name/ko/komikaze/package.nix
new file mode 100644
index 000000000000..a203174dc643
--- /dev/null
+++ b/pkgs/by-name/ko/komikaze/package.nix
@@ -0,0 +1,29 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "komikaze";
+  version = "0-unstable-2000-09-23";
+
+  src = fetchzip {
+    url = "https://www.1001fonts.com/download/komikaze.zip";
+    hash = "sha256-daJRwgkzL5v224KwkaGMK2FqVnfin8+8WvMTvXTkCGE=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 *.ttf -t $out/share/fonts/ttf
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://pedroreina.net/apostrophiclab/0045-Komikaze/komikaze.html";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ pancaek ];
+    platforms = lib.platforms.all;
+  };
+}
