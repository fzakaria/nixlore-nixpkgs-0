From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.swipe-card: init at 5.0.0
Date: Mon, 19 Oct 2026 11:49:04 +0000
Message-ID: <575969.patch.930a91b1e465@nixpkgs.nixlore.dev>
In-Reply-To: <575969@nixpkgs.nixlore.dev>
References: <575969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575969/commits/930a91b1e4652d4baff3e44ebce9bffa3f8b54bf
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swipe-card/package.nix                    | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix
new file mode 100644
index 000000000000..203815364097
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-card/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  nodejs,
+  yarnConfigHook,
+  yarnBuildHook,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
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
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-rtc5vAPWmPYiORf4LkPpa4IB8Oi0VQpS+1kWhXiUMo8=";
+  };
+
+  # drop the prebuilt bundle checked into the repo, so the build regenerates it
+  postPatch = ''
+    rm dist/swipe-card.js
+  '';
+
+  nativeBuildInputs = [
+    nodejs
+    yarnConfigHook
+    yarnBuildHook
+  ];
+
+  # `build` also runs eslint
+  yarnBuildScript = "rollup";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 dist/swipe-card.js $out/swipe-card.js
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Card that allows you to swipe through multiple cards for Home Assistant Lovelace";
+    homepage = "https://github.com/bramkragten/swipe-card";
+    changelog = "https://github.com/bramkragten/swipe-card/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
