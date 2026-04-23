From: "Erin" <79354991+oati@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nibbler: init at 2.5.8
Date: Thu, 23 Apr 2026 19:35:28 +0000
Message-ID: <512882.patch.c004390ab6ad@nixpkgs.nixlore.dev>
In-Reply-To: <512882@nixpkgs.nixlore.dev>
References: <512882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512882/commits/c004390ab6ad8c00c41b20a716be3bfc9dd75658
X-GitHub-Login: oati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nibbler/package.nix | 52 +++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ni/nibbler/package.nix

diff --git a/pkgs/by-name/ni/nibbler/package.nix b/pkgs/by-name/ni/nibbler/package.nix
new file mode 100644
index 000000000000..1c19dce8b477
--- /dev/null
+++ b/pkgs/by-name/ni/nibbler/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  electron,
+  makeBinaryWrapper,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nibbler";
+  version = "2.5.8";
+
+  src = fetchFromGitHub {
+    owner = "rooklift";
+    repo = "nibbler";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wB4UjgPg7Y1jJPC6Wl10atZaVplnDL/hZyfEiq11/ck=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/nibbler $out/bin
+    cp -r files/src/* $out/share/nibbler/
+
+    install -Dm644 files/res/nibbler.png -t $out/share/icons/hicolor/512x512/apps
+    install -Dm644 files/res/nibbler.svg -t $out/share/icons/hicolor/scalable/apps
+    install -Dm644 files/res/linux/nibbler.desktop -t $out/share/applications
+
+    makeWrapper '${lib.getExe electron}' "$out/bin/nibbler" \
+      --add-flags "$out/share/nibbler" \
+      --inherit-argv0
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A real-time analysis GUI for Leela Chess Zero";
+    homepage = "https://github.com/rooklift/nibbler";
+    changelog = "https://github.com/rooklift/nibbler/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ oati ];
+    mainProgram = "nibbler";
+  };
+})
