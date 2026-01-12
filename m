From: "Adrien Cosson" <ad.cosson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luciole: init at 2026-01-19
Date: Mon, 12 Jan 2026 15:36:40 +0000
Message-ID: <479390.patch.4646904ff42c@nixpkgs.nixlore.dev>
In-Reply-To: <479390@nixpkgs.nixlore.dev>
References: <479390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479390/commits/4646904ff42cc5c2091a8ab14539762bb4f48971
X-GitHub-Login: AdrienCos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luciole/package.nix | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/lu/luciole/package.nix

diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix
new file mode 100644
index 000000000000..5338555e8af3
--- /dev/null
+++ b/pkgs/by-name/lu/luciole/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "luciole";
+  version = "2026-01-19";
+
+  src = fetchzip {
+    url = "https://luciole-vision.com/fonts/Luciole_webfonts.zip";
+    hash = "sha256-67yd5U8RmTX+zf9qnmrnZ4WITV674DJcYWovXaS402Y=";
+  };
+
+  # The .zip contains multiple formats, only install the .ttf ones
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out/share/fonts/truetype $src/Luciole_webfonts/Luciole-*/*.ttf
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://luciole-vision.com";
+    description = "Sans-serif typeface optimized for visual impairment";
+    longDescription = ''
+      Luciole is a new typeface developed explicitly for visually impaired people.
+    '';
+    license = lib.licenses.cc-by-40;
+    maintainers = with lib.maintainers; [ AdrienCos ];
+    platforms = lib.platforms.all;
+  };
+})
