From: "MythbladeStudios" <201421987+MythbladeStudios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twemoji-colr: init at 0.7.0
Date: Thu, 01 Oct 2026 21:46:46 +0000
Message-ID: <569196.patch.9d9e39d07d98@nixpkgs.nixlore.dev>
In-Reply-To: <569196@nixpkgs.nixlore.dev>
References: <569196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569196/commits/9d9e39d07d98fff275c3f24052fa5a0ab529d651
X-GitHub-Login: MythbladeStudios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twemoji-colr/package.nix | 40 ++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/tw/twemoji-colr/package.nix

diff --git a/pkgs/by-name/tw/twemoji-colr/package.nix b/pkgs/by-name/tw/twemoji-colr/package.nix
new file mode 100644
index 000000000000..4dee541646aa
--- /dev/null
+++ b/pkgs/by-name/tw/twemoji-colr/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "twemoji-colr";
+  version = "0.7.0";
+
+  src = fetchurl {
+    url = "https://github.com/mozilla/twemoji-colr/releases/download/v${finalAttrs.version}/Twemoji.Mozilla.ttf";
+    hash = "sha256-bZAVLuDSnoL+Kod5OvWqS3rRPmU4NgiJ4UHoHtKZ7o4=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 $src $out/share/fonts/truetype/Twemoji.Mozilla.ttf
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Twemoji font in COLR/CPAL layered format";
+    homepage = "https://github.com/mozilla/twemoji-colr";
+    license = with lib.licenses; [
+      asl20
+      cc-by-40
+    ];
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+})
