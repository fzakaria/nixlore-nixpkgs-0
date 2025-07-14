From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slushload: init at 3
Date: Mon, 14 Jul 2025 22:50:46 +0000
Message-ID: <425229.patch.4261815f5c68@nixpkgs.nixlore.dev>
In-Reply-To: <425229@nixpkgs.nixlore.dev>
References: <425229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425229/commits/4261815f5c6861dbe196e7ac6ba5f43610b8b7c3
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: bloxx12 <75451918+bloxx12@users.noreply.github.com>
---
 pkgs/by-name/sl/slushload/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/sl/slushload/package.nix

diff --git a/pkgs/by-name/sl/slushload/package.nix b/pkgs/by-name/sl/slushload/package.nix
new file mode 100644
index 000000000000..38f3fad72542
--- /dev/null
+++ b/pkgs/by-name/sl/slushload/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  makeWrapper,
+  wineWowPackages,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "slushload";
+  version = "3";
+
+  src = fetchzip {
+    url = "https://csdb.dk/getinternalfile.php/222989/slushload_v${finalAttrs.version}.zip";
+    hash = "sha256-xXcLaEsM+4IrAi96JyPRCdIhQ8jhf44/4E3Ba18mddE=";
+    stripRoot = false;
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share}
+    makeWrapper ${wineWowPackages.base}/bin/wine $out/bin/slushload \
+      --set WINEDEBUG "-all" \
+      --run "export WINEPREFIX=''${XDG_DATA_HOME:-\$HOME/.local/share}/slushload" \
+      --add-flags $src/slushload_v3.exe
+
+    cp $src/huffmanloader.asm $out/share
+    cp $src/readme.txt $out/share
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Make turbo tape images from .prg files";
+    homepage = "https://csdb.dk/release/?id=212586";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    mainProgram = "slushload";
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+  };
+})
