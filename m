From: "djmaxus" <44438314+djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mpm-unwrapped: init at 2026.3
Date: Thu, 02 Apr 2026 22:25:47 +0000
Message-ID: <506150.patch.2c4d8b48c2cc@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150/commits/2c4d8b48c2cc1f4a2dbc9f64ae9d5f04b2f41734
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce MATLAB Package Manager:
https://www.mathworks.com/products/mpm.html
---
 pkgs/by-name/mp/mpm-unwrapped/package.nix | 60 +++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpm-unwrapped/package.nix

diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
new file mode 100644
index 000000000000..ae6907697011
--- /dev/null
+++ b/pkgs/by-name/mp/mpm-unwrapped/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  lib,
+  versionCheckHook,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mpm-unwrapped";
+  version = "2026.3";
+
+  passthru.supportedPlatforms = {
+    "aarch64-darwin" = {
+      mathworks_platform = "maca64";
+      hash = "sha256-ESqG7cmVvWfilKN/pM/f6bxPv5Vs8wJ5p2Ne8DD4dI8=";
+    };
+    "x86_64-linux" = {
+      mathworks_platform = "glnxa64";
+      hash = "sha256-lsCa2xT0mXUGunNcs2PsE04ItOOybxlQhmNuKa/qs6M=";
+    };
+  };
+
+  src =
+    let
+      inherit (stdenvNoCC.hostPlatform) system;
+      source =
+        finalAttrs.passthru.supportedPlatforms.${system}
+          or (throw "Platform ${system} is not supported by mpm");
+    in
+    fetchurl {
+      url = "https://ssd.mathworks.com/supportfiles/downloads/mpm/${finalAttrs.version}/${source.mathworks_platform}/mpm";
+      inherit (source) hash;
+    };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -D "$src" "$out"/bin/mpm
+    runHook postInstall
+  '';
+
+  # NOTE: Sandboxed binary can't run on Linux hosts during build.
+  # However, it will work on non-NixOS Linux after installation.
+  # Use `pkgs.mpm` on NixOS and/or if you need `versionCheckHook` enabled
+  doInstallCheck = stdenvNoCC.hostPlatform.isDarwin;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "MATLAB Package Manager";
+    homepage = "https://www.mathworks.com/products/mpm.html";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ djmaxus ];
+    platforms = lib.attrNames finalAttrs.passthru.supportedPlatforms;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "mpm";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+})
