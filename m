From: "Frozen Moon" <120668955+FrozenOverTheMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] Create package.nix for chronicler
Date: Fri, 24 Jul 2026 21:07:53 +0000
Message-ID: <545388.patch.fde21c17f39d@nixpkgs.nixlore.dev>
In-Reply-To: <545388@nixpkgs.nixlore.dev>
References: <545388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545388/commits/fde21c17f39d0ddd9a688cf68d7c9d7b1d6da700
X-GitHub-Login: FrozenOverTheMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chronicler/package.nix | 49 ++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ch/chronicler/package.nix

diff --git a/pkgs/by-name/ch/chronicler/package.nix b/pkgs/by-name/ch/chronicler/package.nix
new file mode 100644
index 000000000000..1f4e5cd7f161
--- /dev/null
+++ b/pkgs/by-name/ch/chronicler/package.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchurl
+, autoPatchelfHook
+, dpkg
+, wrapGAppsHook3
+, gtk3
+, webkitgtk_4_1
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chronicler";
+  version = "0.56.3-alpha";
+
+  src = fetchurl {
+    url = "https://github.com/mak-kirkland/chronicler/releases/download/v${finalAttrs.version}/Chronicler_${lib.versions.majorMinorPatch finalAttrs.version}_amd64.deb";
+    hash = "sha256-0MEh1Zp2hmfBZI2WcpNh58AHOnmLexteIVSllmzefnM=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    webkitgtk_4_1
+  ];
+
+  unpackPhase = "dpkg-deb -x $src .";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r usr/* $out/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A free, offline worldbuilding tool and local wiki for writers and RPG creators";
+    homepage = "https://chronicler.pro/";
+    license = lib.licenses.polyFormShield100;
+    maintainers = with lib.maintainers; [ enderfare frozenoverthemoon ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "chronicler";
+  };
+})
