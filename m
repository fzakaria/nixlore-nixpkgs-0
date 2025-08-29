From: "Gavin Kondrath" <78187175+gavink97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bodoni-moda: init at 2.4-unstable-2024-02-18
Date: Fri, 29 Aug 2025 00:52:24 +0000
Message-ID: <438078.patch.76b3a4643608@nixpkgs.nixlore.dev>
In-Reply-To: <438078@nixpkgs.nixlore.dev>
References: <438078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438078/commits/76b3a4643608994507e97d8af9984590a9ace19a
X-GitHub-Login: gavink97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bodoni-moda/package.nix | 33 +++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/bo/bodoni-moda/package.nix

diff --git a/pkgs/by-name/bo/bodoni-moda/package.nix b/pkgs/by-name/bo/bodoni-moda/package.nix
new file mode 100644
index 000000000000..cd70f1f870b8
--- /dev/null
+++ b/pkgs/by-name/bo/bodoni-moda/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "bodoni-moda";
+  version = "2.4-unstable-2024-02-18";
+
+  src = fetchFromGitHub {
+    owner = "indestructible-type";
+    repo = "Bodoni";
+    rev = "30ce6cdc354ef179a3b72ba0f0e71826e599348c";
+    hash = "sha256-OQi+KKBM+BrmA2pDit6dib5krrQBba5dVCBd2/G5sIM=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/truetype
+    cp fonts/*/*.ttf $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://indestructibletype.com/Bodoni.html";
+    description = "Bodoni Moda a modern no-compromises Bodoni family by indestructible type*";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ gavink97 ];
+  };
+}
