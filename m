From: "paige" <paigely@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linearmouse: init at 0.12.0
Date: Tue, 20 Oct 2026 05:03:12 +0000
Message-ID: <576238.patch.efde14d16fa3@nixpkgs.nixlore.dev>
In-Reply-To: <576238@nixpkgs.nixlore.dev>
References: <576238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576238/commits/efde14d16fa3c0871c4baad4bd77027ff893009c
X-GitHub-Login: ssalggnikool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linearmouse/package.nix | 48 +++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/li/linearmouse/package.nix

diff --git a/pkgs/by-name/li/linearmouse/package.nix b/pkgs/by-name/li/linearmouse/package.nix
new file mode 100644
index 000000000000..6def39908c86
--- /dev/null
+++ b/pkgs/by-name/li/linearmouse/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchurl,
+  stdenvNoCC,
+  _7zz,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  pname = "linearmouse";
+
+  version = "0.12.0";
+
+  src = fetchurl {
+    url = "https://github.com/linearmouse/linearmouse/releases/download/v${finalAttrs.version}/LinearMouse.dmg";
+    hash = "sha256-r/UPPIGM7VpOIqYXTIcuMiN5fUMmP+ZH1/lV+b4Pzzw=";
+  };
+
+  # linearmouse is apfs for some reason and undmg doesnt support that lol
+  nativeBuildInputs = [ _7zz ];
+  unpackCmd = "7zz x $curSrc";
+  sourceRoot = "LinearMouse.app";
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications/LinearMouse.app
+    cp -R . $out/Applications/LinearMouse.app/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Mouse and trackpad utility for Mac";
+    downloadPage = "https://github.com/linearmouse/linearmouse/releases";
+    homepage = "https://github.com/linearmouse/linearmouse";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ paige ];
+  };
+})
