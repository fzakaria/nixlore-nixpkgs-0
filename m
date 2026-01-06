From: "Bear.Y" <code@bearoff.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hammerspoon: init at 1.1.0
Date: Tue, 06 Jan 2026 18:55:28 +0000
Message-ID: <477520.patch.e793a8ea69d5@nixpkgs.nixlore.dev>
In-Reply-To: <477520@nixpkgs.nixlore.dev>
References: <477520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477520/commits/e793a8ea69d5e9923d35651d69087d37204121d0
X-GitHub-Login: bearoffwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hammerspoon/package.nix | 42 +++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ha/hammerspoon/package.nix

diff --git a/pkgs/by-name/ha/hammerspoon/package.nix b/pkgs/by-name/ha/hammerspoon/package.nix
new file mode 100644
index 000000000000..1dd2a425e506
--- /dev/null
+++ b/pkgs/by-name/ha/hammerspoon/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hammerspoon";
+  version = "1.1.0";
+
+  src = fetchurl {
+    url = "https://github.com/Hammerspoon/hammerspoon/releases/download/${finalAttrs.version}/Hammerspoon-${finalAttrs.version}.zip";
+    hash = "sha256-Oe+Qe3mE9s04d41b7jdyq6yL5rSKpGof9detzNQec7U=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r Hammerspoon.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Staggeringly powerful macOS desktop automation with Lua";
+    homepage = "https://www.hammerspoon.org";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      bearoffwork
+    ];
+    platforms = lib.platforms.darwin;
+  };
+})
