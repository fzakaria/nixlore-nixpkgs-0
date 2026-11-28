From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] netease-cloud-music: init at 3.1.8.3330
Date: Sat, 28 Nov 2026 02:06:33 +0000
Message-ID: <594425.patch.7f45a7ba26c6@nixpkgs.nixlore.dev>
In-Reply-To: <594425@nixpkgs.nixlore.dev>
References: <594425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594425/commits/7f45a7ba26c6caaf4911f578d41488a33b08be13
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-sol)
---
 .../ne/netease-cloud-music/package.nix        | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ne/netease-cloud-music/package.nix

diff --git a/pkgs/by-name/ne/netease-cloud-music/package.nix b/pkgs/by-name/ne/netease-cloud-music/package.nix
new file mode 100644
index 000000000000..6d6626b6d351
--- /dev/null
+++ b/pkgs/by-name/ne/netease-cloud-music/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "netease-cloud-music";
+  version = "3.1.8.3330";
+
+  src = fetchurl {
+    url = "https://d1.music.126.net/dmusic/NeteaseCloudMusic_Music_official_${finalAttrs.version}.dmg";
+    hash = "sha256-htcIUyoOuEQ/kgaDBphYLiC5G1AtUsFqTeqOPcSd/vs=";
+
+    # The download server rejects curl's default user agent.
+    curlOptsList = [
+      "-A"
+      "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Safari/605.1.15"
+    ];
+  };
+
+  dontUnpack = true;
+  dontStrip = true;
+
+  nativeBuildInputs = [ _7zz ];
+
+  installPhase = ''
+    runHook preInstall
+
+    unpackDir="$TMPDIR/unpacked"
+    mkdir -p "$unpackDir"
+    # 7zz reports an HFS+ metadata error after it extracts the app bundle.
+    7zz x -y -o"$unpackDir" "$src" >/dev/null 2>&1 || test -n "$(find "$unpackDir" -type d -name NeteaseMusic.app -print -quit)"
+    app="$(find "$unpackDir" -type d -name NeteaseMusic.app -print -quit)"
+    test -n "$app"
+
+    mkdir -p "$out/Applications"
+    cp -a "$app" "$out/Applications/"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    /usr/bin/codesign --verify --deep --strict "$out/Applications/NeteaseMusic.app"
+  '';
+
+  meta = {
+    description = "Official desktop client for NetEase Cloud Music";
+    homepage = "https://music.163.com/";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ nikopit ];
+  };
+})
