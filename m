From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ha-linky: init at 1.8.0
Date: Fri, 26 Jun 2026 19:42:31 +0000
Message-ID: <535785.patch.9991adce2077@nixpkgs.nixlore.dev>
In-Reply-To: <535785@nixpkgs.nixlore.dev>
References: <535785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535785/commits/9991adce2077a35b732dd40b5e81f9baffd253e1
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/ha-linky/config-path.patch | 19 +++++++++
 pkgs/by-name/ha/ha-linky/package.nix       | 48 ++++++++++++++++++++++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ha/ha-linky/config-path.patch
 create mode 100644 pkgs/by-name/ha/ha-linky/package.nix

diff --git a/pkgs/by-name/ha/ha-linky/config-path.patch b/pkgs/by-name/ha/ha-linky/config-path.patch
new file mode 100644
index 000000000000..2a86da4e51a6
--- /dev/null
+++ b/pkgs/by-name/ha/ha-linky/config-path.patch
@@ -0,0 +1,19 @@
+--- a/src/config.ts
++++ b/src/config.ts
+@@ -1,5 +1,7 @@
+ import { readFileSync } from 'node:fs';
+
++const CONFIG_PATH = process.env.CONFIG_PATH || '/data/options.json'
++
+ export type MeterConfig = {
+   prm: string;
+   token: string;
+@@ -25,7 +27,7 @@ export function getUserConfig(): UserConfig {
+   let parsed: { meters?: any[]; costs?: any } = {};
+
+   try {
+-    parsed = JSON.parse(readFileSync('/data/options.json', 'utf8'));
++    parsed = JSON.parse(readFileSync(CONFIG_PATH, 'utf8'));
+   } catch (e) {
+     throw new Error('Cannot read user configuration: ' + e.toString());
+   }
diff --git a/pkgs/by-name/ha/ha-linky/package.nix b/pkgs/by-name/ha/ha-linky/package.nix
new file mode 100644
index 000000000000..5592888e3c47
--- /dev/null
+++ b/pkgs/by-name/ha/ha-linky/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "ha-linky";
+  version = "1.8.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bokub";
+    repo = "ha-linky";
+    tag = finalAttrs.version;
+    hash = "sha256-4hQ5bQ2CxlSDLw4yxakOpnij2gJ0FSyH8OWjX4iCkOE=";
+  };
+
+  npmDepsHash = "sha256-j8q0ouD9BSnQ3Yb2tsn+tON+YXh30fynnlDtNbtiVyQ=";
+
+  patches = [
+    ./config-path.patch
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/node_modules/ha-linky
+    mkdir $out/bin
+    mv node_modules package-lock.json repository.yaml tsconfig.json src \
+      config.yaml dist icon.png logo.png package.json $out/lib/node_modules/ha-linky/
+    makeWrapper ${lib.getExe nodejs} $out/bin/ha-linky \
+      --add-flags "$out/lib/node_modules/ha-linky/dist/index.js" \
+      --set "NODE_PATH" "$out/lib/node_modules/ha-linky/node_modules"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Home Assistant app to sync Energy dashboards with your Linky smart meter";
+    homepage = "https://github.com/bokub/ha-linky";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ratcornu ];
+    mainProgram = "ha-linky";
+  };
+})
