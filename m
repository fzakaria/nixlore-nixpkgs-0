From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] secretive: init at 3.0.4
Date: Mon, 10 Nov 2025 10:52:40 +0000
Message-ID: <460316.patch.4a594bd62fe7@nixpkgs.nixlore.dev>
In-Reply-To: <460316@nixpkgs.nixlore.dev>
References: <460316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460316/commits/4a594bd62fe7871c49ce855e18485e25229c1888
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Secretive is a macOS application that stores SSH keys in the Secure
Enclave, preventing them from being exported by design. It supports
Touch ID or Apple Watch authentication for key access and provides
activity notifications when keys are used.
---
 pkgs/by-name/se/secretive/package.nix | 34 +++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/se/secretive/package.nix

diff --git a/pkgs/by-name/se/secretive/package.nix b/pkgs/by-name/se/secretive/package.nix
new file mode 100644
index 000000000000..af098e0e741d
--- /dev/null
+++ b/pkgs/by-name/se/secretive/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "secretive";
+  version = "3.0.4";
+
+  src = fetchzip {
+    url = "https://github.com/maxgoedjen/secretive/releases/download/v${finalAttrs.version}/Secretive.zip";
+    hash = "sha256-dZqcYnEHaeUN92lYIlGcv3qXPEIKY5z1LLJiSyeY2BM=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R Secretive.app "$out/Applications/"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Store SSH keys in the Secure Enclave";
+    homepage = "https://github.com/maxgoedjen/secretive";
+    changelog = "https://github.com/maxgoedjen/secretive/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ shgew ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
