From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] palmier-pro: init at 0.4.5
Date: Tue, 30 Jun 2026 09:53:52 +0000
Message-ID: <536980.patch.e51c6a943fc1@nixpkgs.nixlore.dev>
In-Reply-To: <536980@nixpkgs.nixlore.dev>
References: <536980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536980/commits/e51c6a943fc17513c0b497c1a53c37ffcdc6b505
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: pi coding agent with glm-5.2
---
 pkgs/by-name/pa/palmier-pro/package.nix | 59 +++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/pa/palmier-pro/package.nix

diff --git a/pkgs/by-name/pa/palmier-pro/package.nix b/pkgs/by-name/pa/palmier-pro/package.nix
new file mode 100644
index 000000000000..b73dd2771610
--- /dev/null
+++ b/pkgs/by-name/pa/palmier-pro/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeWrapper,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "palmier-pro";
+  version = "0.4.5";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/palmier-io/palmier-pro/releases/download/v${finalAttrs.version}/PalmierPro.dmg";
+    hash = "sha256-m97i2EsEYjJ0TAu+FUAFMNRAvggVbzUr1+l2EAzz9do=";
+  };
+
+  sourceRoot = ".";
+
+  unpackCmd = ''
+    mnt=$(TMPDIR=/tmp mktemp -d -t nix-XXXXXXXXXX)
+    finish() {
+      /usr/bin/hdiutil detach "$mnt" -force
+      rm -rf "$mnt"
+    }
+    trap finish EXIT
+    /usr/bin/hdiutil attach -nobrowse -mountpoint "$mnt" "$curSrc"
+    cp -a "$mnt"/PalmierPro.app "$PWD"/
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -r PalmierPro.app $out/Applications
+    makeWrapper $out/Applications/PalmierPro.app/Contents/MacOS/PalmierPro $out/bin/palmier-pro
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "macOS video editor built for AI";
+    homepage = "https://www.palmier.io/";
+    changelog = "https://github.com/palmier-io/palmier-pro/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    platforms = [ "aarch64-darwin" ];
+    mainProgram = "palmier-pro";
+  };
+})
