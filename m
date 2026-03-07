From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qiec104: init at 1.1.1
Date: Sat, 07 Mar 2026 08:39:36 +0000
Message-ID: <497489.patch.b2f13517a95f@nixpkgs.nixlore.dev>
In-Reply-To: <497489@nixpkgs.nixlore.dev>
References: <497489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497489/commits/b2f13517a95faf15ddad0e8a4d11760970a6406e
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qi/qiec104/package.nix | 64 +++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/qi/qiec104/package.nix

diff --git a/pkgs/by-name/qi/qiec104/package.nix b/pkgs/by-name/qi/qiec104/package.nix
new file mode 100644
index 000000000000..c16a39f29664
--- /dev/null
+++ b/pkgs/by-name/qi/qiec104/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  copyDesktopItems,
+  makeDesktopItem,
+  qt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qiec104";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "MicroKoder";
+    repo = "QIEC104";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/kIAWxeJATKSEqXfRA3/6+TbHVeaIWZqsMYumvj2OuU=";
+  };
+
+  nativeBuildInputs = [
+    qt5.qmake
+    qt5.wrapQtAppsHook
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux copyDesktopItems;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "qiec104";
+      desktopName = "Q104";
+      comment = finalAttrs.meta.description;
+      exec = finalAttrs.meta.mainProgram;
+      icon = "Q104";
+      terminal = false;
+      categories = [ "Utility" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm755 Q104 -t $out/bin
+      install -Dm644 icons/Q104.png -t $out/share/icons/hicolor/128x128/apps
+    ''}
+
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/{Applications,bin}
+      mv Q104.app $out/Applications
+      ln -s $out/Applications/Q104.app/Contents/MacOS/Q104 $out/bin/Q104
+    ''}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Small IEC104 client";
+    homepage = "https://github.com/MicroKoder/QIEC104";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.unix;
+    mainProgram = "Q104";
+  };
+})
