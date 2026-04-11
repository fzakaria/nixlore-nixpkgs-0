From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-lovelace-modules.sonos-card: init at 10.6.8
Date: Sat, 11 Apr 2026 03:01:24 +0000
Message-ID: <508814.patch.09b30112a1a4@nixpkgs.nixlore.dev>
In-Reply-To: <508814@nixpkgs.nixlore.dev>
References: <508814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508814/commits/09b30112a1a4c7a395a7db251cc6031e59c31d9c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sonos-card/package.nix                    | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
new file mode 100644
index 000000000000..55f0f7e61901
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "sonos-card";
+  version = "10.6.8";
+
+  src = fetchFromGitHub {
+    owner = "punxaphil";
+    repo = "custom-sonos-card";
+    tag = "v${version}";
+    hash = "sha256-hs2NU/2m/PpjdX9Te5MnXwPoyYVruJbcCKdD004ARxc=";
+  };
+
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail "npm run lint -- --fix &&" "" \
+      --replace-fail "&& bash create-dist-maxi-media-player.sh" ""
+  '';
+
+  npmDepsHash = "sha256-dCxu4SKAzEI2sGyZMEMPxmrGA3LE1jppG4VAVq45vSs=";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D dist/custom-sonos-card.js $out/custom-sonos-card.js
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "custom-sonos-card.js";
+
+  meta = {
+    changelog = "https://github.com/punxaphil/custom-sonos-card/releases/tag/${src.tag}";
+    description = "Lovelace card for controlling Sonos speakers in Home Assistant";
+    homepage = "https://github.com/punxaphil/custom-sonos-card";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+}
