From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magento-cache-clean: init at 1.1.6
Date: Fri, 20 Nov 2026 14:13:00 +0000
Message-ID: <590875.patch.03b72b9def08@nixpkgs.nixlore.dev>
In-Reply-To: <590875@nixpkgs.nixlore.dev>
References: <590875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590875/commits/03b72b9def08ce6a3eefcb2d0a127cd148be0431
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/magento-cache-clean/package.nix        | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ma/magento-cache-clean/package.nix

diff --git a/pkgs/by-name/ma/magento-cache-clean/package.nix b/pkgs/by-name/ma/magento-cache-clean/package.nix
new file mode 100644
index 000000000000..9d5eaef91daf
--- /dev/null
+++ b/pkgs/by-name/ma/magento-cache-clean/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nodejs,
+  makeBinaryWrapper,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "magento-cache-clean";
+  version = "1.1.6";
+
+  src = fetchFromGitHub {
+    owner = "mage-os";
+    repo = "magento-cache-clean";
+    tag = finalAttrs.version;
+    hash = "sha256-J1Tg6PyW/IdXv9B2YoAH1z93TJyaWpsMvca9+n8p6AQ=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/magento-cache-clean $out/bin
+    cp -r bin node_modules $out/lib/magento-cache-clean/
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/cache-clean.js \
+      --add-flags "$out/lib/magento-cache-clean/bin/cache-clean.js"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "File watcher based cache cleaner for Magento 2";
+    homepage = "https://github.com/mage-os/magento-cache-clean";
+    changelog = "https://github.com/mage-os/magento-cache-clean/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ piotrkwiecinski ];
+    mainProgram = "cache-clean.js";
+  };
+})
