From: "Fady Adal" <2masadel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kap: init at 3.6.0
Date: Wed, 22 Oct 2025 03:28:19 +0000
Message-ID: <454431.patch.e5ac18437d64@nixpkgs.nixlore.dev>
In-Reply-To: <454431@nixpkgs.nixlore.dev>
References: <454431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454431/commits/e5ac18437d641eb5ab9830d2a56604e3a4fc9466
X-GitHub-Login: f64u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kap: fix x64 hash

kap: suggestions
---
 pkgs/by-name/ka/kap/package.nix | 54 +++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ka/kap/package.nix

diff --git a/pkgs/by-name/ka/kap/package.nix b/pkgs/by-name/ka/kap/package.nix
new file mode 100644
index 000000000000..90b37d011559
--- /dev/null
+++ b/pkgs/by-name/ka/kap/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+  nix-update-script,
+}:
+let
+  archs = {
+    x86_64-darwin = {
+      suffix = "x64";
+      hash = "sha256-gIbdEJYxd7h4vccJCB5O+7xxO66stk2WK80IG9C/eA8=";
+    };
+    aarch64-darwin = {
+      suffix = "arm64";
+      hash = "sha256-D0tp1f1OxZ2ntuFTciMUyT3CY9srgcDQGR4lY2BHPOM=";
+    };
+  };
+  system = archs.${stdenvNoCC.hostPlatform.system};
+in
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kap";
+  version = "3.6.0";
+
+  src = fetchurl {
+    url = "https://github.com/wulkano/Kap/releases/download/v${finalAttrs.version}/Kap-${finalAttrs.version}-${system.suffix}.dmg";
+    inherit (system) hash;
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ undmg ];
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
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open-source screen recorder built with web technology";
+    homepage = "https://getkap.co";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ f64u ];
+    platforms = lib.platforms.darwin;
+  };
+})
