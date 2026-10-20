From: "paige" <paigely@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrpc: init at 1.0.6
Date: Tue, 20 Oct 2026 05:13:56 +0000
Message-ID: <576243.patch.4fedf9c621a7@nixpkgs.nixlore.dev>
In-Reply-To: <576243@nixpkgs.nixlore.dev>
References: <576243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576243/commits/4fedf9c621a70ed3ad3cc4e7c571bc722e98ff16
X-GitHub-Login: ssalggnikool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrpc/package.nix | 45 ++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/xr/xrpc/package.nix

diff --git a/pkgs/by-name/xr/xrpc/package.nix b/pkgs/by-name/xr/xrpc/package.nix
new file mode 100644
index 000000000000..da9000a6b74b
--- /dev/null
+++ b/pkgs/by-name/xr/xrpc/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchzip,
+  unzip,
+  stdenvNoCC,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  pname = "xrpc";
+  version = "1.0.6";
+
+  src = fetchzip {
+    url = "https://github.com/llsc12/XRPC/releases/download/v${finalAttrs.version}/XRPC.zip";
+    hash = "sha256-S1MDVYP6sNRRZf5qrx+BK6OWCu13w15syfbD8duPkNE=";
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
+    mkdir -p $out/Applications/XRPC.app
+    cp -R . $out/Applications/XRPC.app/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Xcode Discord Rich Presence utility";
+    downloadPage = "https://github.com/llsc12/XRPC/releases/";
+    homepage = "https://github.com/llsc12/XRPC";
+    donationPage = "https://github.com/sponsors/llsc12";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ paige ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
