From: "Kacper Gajko" <kacper.gajko1@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-lovelace-modules.kiosk-mode: init at 10.0.1
Date: Wed, 25 Feb 2026 20:40:14 +0000
Message-ID: <494146.patch.1cd129ecaefd@nixpkgs.nixlore.dev>
In-Reply-To: <494146@nixpkgs.nixlore.dev>
References: <494146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494146/commits/1cd129ecaefdd3070031b14c032b0f5098d4c656
X-GitHub-Login: Teeco123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kiosk-mode/package.nix                    | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix
new file mode 100644
index 000000000000..3e5bc5e5381b
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm,
+  nodejs,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kiosk-mode";
+  version = "10.0.1";
+
+  src = fetchFromGitHub {
+    owner = "nemesisre";
+    repo = "kiosk-mode";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y8ck4Y8tmZkUv35n78u+PRc+i6wF6iuhYbQJ7wQPVqE=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 3;
+    hash = "sha256-4pTI5d1Mn/GtbjkOAyemxXN2k2rRj8kYS4t2C6OLVSc=";
+  };
+
+  nativeBuildInputs = [
+    pnpmConfigHook
+    pnpm
+    nodejs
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
+    mkdir -p "$out"
+    cp dist/* "$out"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Hides the Home Assistant header and/or sidebar";
+    homepage = "https://github.com/NemesisRE/kiosk-mode";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ teeco123 ];
+    platforms = lib.platforms.all;
+  };
+})
