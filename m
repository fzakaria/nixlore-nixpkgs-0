From: "paige" <paigely@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcodes-app: init at 4.1.1b41
Date: Tue, 20 Oct 2026 03:59:25 +0000
Message-ID: <576225.patch.4e7975fe4b41@nixpkgs.nixlore.dev>
In-Reply-To: <576225@nixpkgs.nixlore.dev>
References: <576225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576225/commits/4e7975fe4b41d4be107deeda3dd1af8ab2b8f42a
X-GitHub-Login: ssalggnikool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcodes-app/package.nix | 45 ++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/xc/xcodes-app/package.nix

diff --git a/pkgs/by-name/xc/xcodes-app/package.nix b/pkgs/by-name/xc/xcodes-app/package.nix
new file mode 100644
index 000000000000..8754e94fd843
--- /dev/null
+++ b/pkgs/by-name/xc/xcodes-app/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchzip,
+  stdenvNoCC,
+  unzip,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  pname = "xcodes-app";
+  version = "4.1.1b41";
+
+  src = fetchzip {
+    url = "https://github.com/XcodesOrg/XcodesApp/releases/download/v${finalAttrs.version}/Xcodes.zip";
+    hash = "sha256-Ncm9aeRCMwEfJQuLHQaoo9UVhGQopbDAPK6d5ZjBDYs= ";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -R Xcodes.app $out/Applications/Xcodes.app
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "The easiest way to install and switch between multiple versions of Xcode";
+    downloadPage = "https://github.com/XcodesOrg/XcodesApp/releases";
+    homepage = "https://github.com/XcodesOrg/XcodesApp";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ paige ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
