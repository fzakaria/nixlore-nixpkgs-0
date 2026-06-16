From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macshot: init at 4.1.2
Date: Tue, 16 Jun 2026 09:54:42 +0000
Message-ID: <532264.patch.92962e488825@nixpkgs.nixlore.dev>
In-Reply-To: <532264@nixpkgs.nixlore.dev>
References: <532264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532264/commits/92962e4888259ab71de5b8b139a8bfdb616fa37b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macshot/package.nix | 51 +++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ma/macshot/package.nix

diff --git a/pkgs/by-name/ma/macshot/package.nix b/pkgs/by-name/ma/macshot/package.nix
new file mode 100644
index 000000000000..30bd9961fa42
--- /dev/null
+++ b/pkgs/by-name/ma/macshot/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "macshot";
+  version = "4.1.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/sw33tLie/macshot/releases/download/v${finalAttrs.version}/MacShot.dmg";
+    hash = "sha256-5o8l6MvGs58zSPKaR4RQZ2UgWsqcQRaRUsd8cS62VVg=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    undmg
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R macshot.app "$out/Applications/"
+
+    mkdir -p "$out/bin"
+    ln -s "$out/Applications/macshot.app/Contents/MacOS/macshot" "$out/bin/macshot"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Feature-packed native macOS screenshot & recording tool";
+    homepage = "https://github.com/sw33tLie/macshot";
+    changelog = "https://github.com/sw33tLie/macshot/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "macshot";
+    platforms = lib.platforms.darwin;
+  };
+})
