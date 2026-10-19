From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.config-template-card: init at 1.3.6
Date: Mon, 19 Oct 2026 11:54:46 +0000
Message-ID: <575972.patch.d2dd24d4cad3@nixpkgs.nixlore.dev>
In-Reply-To: <575972@nixpkgs.nixlore.dev>
References: <575972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575972/commits/d2dd24d4cad33349cdc992dd36dfbabaff667802
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../config-template-card/package.nix          | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/config-template-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/config-template-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/config-template-card/package.nix
new file mode 100644
index 000000000000..66aca822e677
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/config-template-card/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  nodejs,
+  yarnConfigHook,
+  yarnBuildHook,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "config-template-card";
+  version = "1.3.6";
+
+  src = fetchFromGitHub {
+    owner = "iantrich";
+    repo = "config-template-card";
+    tag = finalAttrs.version;
+    hash = "sha256-Vly812iOkER7XUDcAYgxCipfX/j4slVUaX+QFqZSobA=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-xXU/0od1FTge40S4slwL1gpTKrH0Y/JgcUP+kvcon8o=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    yarnConfigHook
+    yarnBuildHook
+  ];
+
+  # rollup-plugin-typescript2 tries to require tslib/package.json, but the bundled tslib 2.1.0 uses the legacy "./": "./" exports subpath pattern,
+  # which newer Node no longer honours. Rewrite it to the supported wildcard form.
+  preBuild = ''
+    substituteInPlace node_modules/rollup-plugin-typescript2/node_modules/tslib/package.json \
+      --replace-fail '"./": "./"' '"./*": "./*"'
+  '';
+
+  # `build` also runs eslint
+  yarnBuildScript = "rollup";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 dist/config-template-card.js $out/config-template-card.js
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Templatable Lovelace configurations";
+    homepage = "https://github.com/iantrich/config-template-card";
+    changelog = "https://github.com/iantrich/config-template-card/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
