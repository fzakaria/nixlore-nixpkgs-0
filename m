From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.battery-state-card: init at 3.3.0
Date: Thu, 05 Mar 2026 23:32:18 +0000
Message-ID: <497017.patch.0e8017c907b5@nixpkgs.nixlore.dev>
In-Reply-To: <497017@nixpkgs.nixlore.dev>
References: <497017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497017/commits/0e8017c907b57b9bd3da4f3c38ec32f2bfcae3f2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../battery-state-card/package.nix            | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix
new file mode 100644
index 000000000000..dcd9a31316e2
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "battery-state-card";
+  version = "3.3.0";
+
+  src = fetchFromGitHub {
+    owner = "maxwroc";
+    repo = "battery-state-card";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/oFW80zCp4vnRc3ZKVJtvNH11UPrdustFDktZdnFiQM=";
+  };
+
+  npmDepsHash = "sha256-TYiUTzNsaEwy9Y5O0UyFXCGFJ/jdjTek3B5CVvac+p8=";
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install ./dist/battery-state-card.js -Dt $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Battery state card for Home Assistant";
+    homepage = "https://github.com/maxwroc/battery-state-card";
+    changelog = "https://github.com/maxwroc/battery-state-card/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    platforms = lib.platforms.all;
+  };
+})
