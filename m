From: "Myzel394" <myzel394.xyllian@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] orbit: init at 1.5
Date: Mon, 13 Apr 2026 20:49:29 +0000
Message-ID: <509729.patch.99de890bbe14@nixpkgs.nixlore.dev>
In-Reply-To: <509729@nixpkgs.nixlore.dev>
References: <509729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509729/commits/99de890bbe1464a28bd74fd8666a3738f9740c85
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orbit/package.nix | 47 +++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/or/orbit/package.nix

diff --git a/pkgs/by-name/or/orbit/package.nix b/pkgs/by-name/or/orbit/package.nix
new file mode 100644
index 000000000000..bc3f6cef3336
--- /dev/null
+++ b/pkgs/by-name/or/orbit/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "orbit";
+  version = "1.5";
+
+  src = fetchurl {
+    url = "https://github.com/yuzeguitarist/Orbit/releases/download/v${finalAttrs.version}/Orbit.dmg";
+    hash = "sha256-SNwJGUbV6BPmObmMsAui9qXwOPkGheVJ4Ezy6C0Ozpg=";
+  };
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  dontBuild = true;
+  dontFixup = true;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A radial, gesture-first app switcher and file hub for macOS.";
+    homepage = "https://github.com/yuzeguitarist/Orbit";
+    changelog = "https://github.com/yuzeguitarist/Orbit/releases/tag/v${finalAttrs.version}";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.darwin;
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ myzel394 ];
+  };
+})
