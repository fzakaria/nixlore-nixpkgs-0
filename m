From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxgw-neozhisong: init at 1.055
Date: Wed, 17 Dec 2025 05:13:14 +0000
Message-ID: <471563.patch.fcf02ba1b751@nixpkgs.nixlore.dev>
In-Reply-To: <471563@nixpkgs.nixlore.dev>
References: <471563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471563/commits/fcf02ba1b751c8aa3ff009c01b4fd9b08ec5a098
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxgw-neozhisong/package.nix | 46 +++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/lx/lxgw-neozhisong/package.nix

diff --git a/pkgs/by-name/lx/lxgw-neozhisong/package.nix b/pkgs/by-name/lx/lxgw-neozhisong/package.nix
new file mode 100644
index 000000000000..7a2efe2bae29
--- /dev/null
+++ b/pkgs/by-name/lx/lxgw-neozhisong/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchurl,
+  stdenvNoCC,
+  nix-update-script,
+  usePlus ? true,
+}:
+
+let
+  fontName = if usePlus then "LXGWNeoZhiSong" else "LXGWNeoZhiSongPlus";
+in
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "lxgw-neozhisong";
+  version = "1.055";
+
+  src = fetchurl {
+    url = "https://github.com/lxgw/LXGWNeoZhiSong/releases/download/v${finalAttrs.version}/${fontName}.ttf";
+    hash =
+      if usePlus then
+        "sha256-DyrjC9XCwrfCilJ+5OnkzoOk1Iu5CcBm45/idIRb3IE="
+      else
+        "sha256-Enc/WXnHyDS3Gkdb0vEduieR3eJGmpbubebEbu3EyLs=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 $src $out/share/fonts/truetype/${fontName}.ttf
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Chinese serif font derived from IPAmj Mincho";
+    homepage = "https://github.com/lxgw/LXGWNeoZhiSong";
+    changelog = "https://github.com/lxgw/LxgwNeoZhiSong/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.ipa;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ chillcicada ];
+  };
+})
