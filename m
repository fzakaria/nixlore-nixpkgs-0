From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-lovelace-modules.weather-radar-card: init at 3.6.5
Date: Wed, 03 Jun 2026 15:00:24 +0000
Message-ID: <527609.patch.66cb67228c6a@nixpkgs.nixlore.dev>
In-Reply-To: <527609@nixpkgs.nixlore.dev>
References: <527609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527609/commits/66cb67228c6af97fbeee76055e8555b1fb4c9e41
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../weather-radar-card/package.nix            | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
new file mode 100644
index 000000000000..8e1bfacc40e1
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "weather-radar-card";
+  version = "3.6.5";
+
+  src = fetchFromGitHub {
+    owner = "jpettitt";
+    repo = "weather-radar-card";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D+aWTcUOVkt99mdl3q1VahJKXDBIbh6RX3psYsjnTLo=";
+  };
+
+  npmDepsFetcherVersion = 2;
+  npmFlags = [ "--legacy-peer-deps" ];
+  npmDepsHash = "sha256-S3PZOcKBseohCKOUSRFCQj6fAJTrZLRD5916iB35rrc=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    shopt -s extglob
+    cp -r dist/!(*.gz) $out/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Rrain radar card using the tiled images from RainViewer";
+    homepage = "https://github.com/jpettitt/weather-radar-card";
+    changelog = "https://github.com/jpettitt/weather-radar-card/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+    platforms = lib.platforms.linux;
+  };
+})
