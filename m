From: "Gambled23" <ipog71@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] swipe-card: init
Date: Tue, 16 Jun 2026 16:45:22 +0000
Message-ID: <532375.patch.7bdd66d1e059@nixpkgs.nixlore.dev>
In-Reply-To: <532375@nixpkgs.nixlore.dev>
References: <532375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532375/commits/7bdd66d1e059045038efdf4c81108e2050c965a2
X-GitHub-Login: Gambled23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swipe-card/package.nix                    | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix
new file mode 100644
index 000000000000..0180f1a7d8be
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchYarnDeps,
+  fetchFromGitHub,
+  yarnBuildHook,
+  yarnConfigHook,
+  nodejs,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swipe-card";
+  version = "5.0.0";
+
+  src = fetchFromGitHub {
+    owner = "bramkragten";
+    repo = "swipe-card";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UC4Oz+2pRdZsNSwjb21jNrTBa+txtXf0CAoJKi2SLXo=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-rtc5vAPWmPYiORf4LkPpa4IB8Oi0VQpS+1kWhXiUMo8=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    nodejs
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp ./dist/swipe-card.js $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Card that allows you to swipe throught multiple cards for Home Assistant Lovelace";
+    homepage = "https://github.com/bramkragten/swipe-card";
+    changelog = "https://github.com/bramkragten/swipe-card/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gambled23 ];
+    platforms = lib.platforms.all;
+  };
+})
\ No newline at end of file
