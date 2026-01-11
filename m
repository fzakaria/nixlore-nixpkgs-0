From: "ryoppippi" <1560508+ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] unocss-language-server: init at 0.1.8
Date: Sun, 11 Jan 2026 13:21:52 +0000
Message-ID: <479027.patch.863b10119eca@nixpkgs.nixlore.dev>
In-Reply-To: <479027@nixpkgs.nixlore.dev>
References: <479027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479027/commits/863b10119eca1d2f912bb0e4cbe05acb16aa22c3
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../un/unocss-language-server/package.nix     | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/un/unocss-language-server/package.nix

diff --git a/pkgs/by-name/un/unocss-language-server/package.nix b/pkgs/by-name/un/unocss-language-server/package.nix
new file mode 100644
index 000000000000..b28a05931321
--- /dev/null
+++ b/pkgs/by-name/un/unocss-language-server/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm,
+  nodejs,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "unocss-language-server";
+  version = "0.1.8";
+
+  src = fetchFromGitHub {
+    owner = "xna00";
+    repo = "unocss-language-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rRi9JvjljvjBbY6UsH2YzAQcp+Z+MqxK7hhDNkpEANw=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 3;
+    hash = "sha256-vGSr+nLtV189QVoe1cKZoX+sUhTlqOe+EgurnXHCILY=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib/unocss-language-server}
+    cp -r {out,bin,node_modules} $out/lib/unocss-language-server/
+
+    chmod +x $out/lib/unocss-language-server/bin/index.js
+    patchShebangs $out/lib/unocss-language-server/bin/index.js
+    ln -s $out/lib/unocss-language-server/bin/index.js $out/bin/unocss-language-server
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Language server for UnoCSS";
+    homepage = "https://github.com/xna00/unocss-language-server";
+    changelog = "https://github.com/xna00/unocss-language-server/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ryoppippi ];
+    mainProgram = "unocss-language-server";
+  };
+})
