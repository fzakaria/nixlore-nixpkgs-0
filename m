From: "Julian Pinzer" <julian@jpinzer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-lovelace-modules.swipe-navigation: init at 1.15.6
Date: Wed, 10 Sep 2025 15:39:04 +0000
Message-ID: <441805.patch.60eea0131549@nixpkgs.nixlore.dev>
In-Reply-To: <441805@nixpkgs.nixlore.dev>
References: <441805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441805/commits/60eea0131549e52f57a56ec054913494f502fda8
X-GitHub-Login: jpinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swipe-navigation/package.nix              | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/swipe-navigation/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-navigation/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-navigation/package.nix
new file mode 100644
index 000000000000..0dd65f13f9e4
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-navigation/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "swipe-navigation";
+  version = "1.15.6";
+
+  src = fetchFromGitHub {
+    owner = "zanna-37";
+    repo = "hass-swipe-navigation";
+    tag = "v${version}";
+    hash = "sha256-4DiZ52YFgyddD299rAMzBbmFNyv0SHEFK5H7kWRdWlw=";
+  };
+
+  npmDepsHash = "sha256-uRH3OcPK0iWru4ULZq2NwzbWNsGl8+wFP3ZxeFzr2BM=";
+
+  buildPhase = ''
+    runHook preBuild
+
+    npx rollup --config
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/swipe-navigation.js $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    changelog = "https://github.com/zanna-37/hass-swipe-navigation/releases/tag/v${version}";
+    description = "Swipe through Home Assistant Dashboard views on mobile";
+    homepage = "https://github.com/zanna-37/hass-swipe-navigation";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jpinz ];
+  };
+}
