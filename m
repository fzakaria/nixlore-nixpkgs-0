From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.fold-entity-row: init at 2.3.2
Date: Tue, 23 Jun 2026 22:27:28 +0000
Message-ID: <534753.patch.0b4b6c94046a@nixpkgs.nixlore.dev>
In-Reply-To: <534753@nixpkgs.nixlore.dev>
References: <534753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534753/commits/0b4b6c94046ab86615c4b3a8131e1effe6b1ad2c
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../add-babel-core-dependency.patch           | 12 ++++++
 .../fold-entity-row/package.nix               | 41 +++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/fold-entity-row/add-babel-core-dependency.patch
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/fold-entity-row/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/fold-entity-row/add-babel-core-dependency.patch b/pkgs/servers/home-assistant/custom-lovelace-modules/fold-entity-row/add-babel-core-dependency.patch
new file mode 100644
index 000000000000..7e3be994d38d
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/fold-entity-row/add-babel-core-dependency.patch
@@ -0,0 +1,12 @@
+diff --git a/package.json b/package.json
+index 1ec793b..74e538e 100644
+--- a/package.json
++++ b/package.json
+@@ -12,6 +12,7 @@
+   "author": "Thomas Lovén",
+   "license": "MIT",
+   "devDependencies": {
++    "@babel/core": "^7.0.0",
+     "@rollup/plugin-babel": "^6.0.4",
+     "@rollup/plugin-json": "^6.1.0",
+     "@rollup/plugin-node-resolve": "^16.0.1",
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/fold-entity-row/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/fold-entity-row/package.nix
new file mode 100644
index 000000000000..2565249d66b2
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/fold-entity-row/package.nix
@@ -0,0 +1,41 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "fold-entity-row";
+  version = "2.3.2";
+
+  src = fetchFromGitHub {
+    owner = "thomasloven";
+    repo = "lovelace-fold-entity-row";
+    tag = "v.${finalAttrs.version}";
+    hash = "sha256-pbH2XNVrZEq3U9Kugq0X5U/CT9LNaWP9su4qWk6oob0=";
+  };
+
+  patches = [ ./add-babel-core-dependency.patch ];
+
+  npmDepsFetcherVersion = 2;
+  npmFlags = [ "--legacy-peer-deps" ];
+  npmDepsHash = "sha256-/pm5K088cOa1M/NqlOJ7RtrxKik95Me/d68yzem9ktI=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp fold-entity-row.js $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Fold away and hide rows in lovelace entities cards.";
+    homepage = "https://github.com/thomasloven/lovelace-fold-entity-row";
+    changelog = "https://github.com/thomasloven/lovelace-fold-entity-row/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rhoriguchi ];
+    platforms = lib.platforms.all;
+  };
+})
