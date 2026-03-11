From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.horizon-card: init at 1.4.0
Date: Wed, 11 Mar 2026 01:12:39 +0000
Message-ID: <498692.patch.c20928c6919a@nixpkgs.nixlore.dev>
In-Reply-To: <498692@nixpkgs.nixlore.dev>
References: <498692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498692/commits/c20928c6919a318203fb7dce5dd5e53e10121611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../horizon-card/package.nix                  | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
new file mode 100644
index 000000000000..15555be3ee4b
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  yarn-berry,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "horizon-card";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "rejuvenate";
+    repo = "lovelace-horizon-card";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-z2cJ6BIhNnzUo9nIFxVyrPBVWSKf35fyLXK72pE8TJw=";
+  };
+
+  nativeBuildInputs = [
+    yarn-berry
+    yarn-berry.yarnBerryConfigHook
+  ];
+
+  offlineCache = yarn-berry.fetchYarnBerryDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-LYPHBnDRcGeXo2btx1A4/e7fr7MYg/2G5GkuG/xDG+I=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install dist/lovelace-horizon-card.js -Dt $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Sun Card successor: Visualize the position of the Sun over the horizon";
+    homepage = "https://github.com/rejuvenate/lovelace-horizon-card";
+    changelog = "https://github.com/rejuvenate/lovelace-horizon-card/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    platforms = lib.platforms.all;
+  };
+})
