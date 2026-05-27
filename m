From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.tankerkoenig-card: init at 1.7.2
Date: Wed, 27 May 2026 14:59:42 +0000
Message-ID: <524880.patch.76bac12323db@nixpkgs.nixlore.dev>
In-Reply-To: <524880@nixpkgs.nixlore.dev>
References: <524880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524880/commits/76bac12323dbfca3c7b62ad1a1ef7576d56735f3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tankerkoenig-card/package.nix             | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix
new file mode 100644
index 000000000000..eedc146d672c
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "tankerkoenig-card";
+  version = "1.7.2";
+
+  src = fetchFromGitHub {
+    owner = "timmaurice";
+    repo = "lovelace-tankerkoenig-card";
+    tag = finalAttrs.version;
+    hash = "sha256-XBgroe7DT8fAaRkwcI5VU69jt1NnPiTcbjQovmrc200=";
+  };
+
+  npmDepsHash = "sha256-Bcu0K4SSDUyYFgYqk1HdjJA6jJSAO7Z53sUOEihv2T4=";
+
+  installPhase = ''
+    runHook preInstall
+
+    install ./dist/tankerkoenig-card.js -Dt $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Lovelace card to display German fuel prices from Tankerkönig";
+    homepage = "https://github.com/timmaurice/lovelace-tankerkoenig-card";
+    changelog = "https://github.com/timmaurice/lovelace-tankerkoenig-card/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    platforms = lib.platforms.all;
+  };
+})
