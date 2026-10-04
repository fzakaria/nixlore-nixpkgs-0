From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-lovelace-modules.toothbrush-card: init at 0.37.0
Date: Sun, 04 Oct 2026 23:45:46 +0000
Message-ID: <570319.patch.08f7b325f322@nixpkgs.nixlore.dev>
In-Reply-To: <570319@nixpkgs.nixlore.dev>
References: <570319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570319/commits/08f7b325f32282d18e6c86080e0409861b9f092b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../toothbrush-card/package.nix               | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
new file mode 100644
index 000000000000..215ec4ea5fc6
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "toothbrush-card";
+  version = "0.37.0";
+
+  src = fetchFromGitHub {
+    owner = "mtheli";
+    repo = "toothbrush-card";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W4/Ns/PkO4cNTQATNCAqVihSPfTsEm4Uuc0GLxT3C5g=";
+  };
+
+  npmDepsHash = "sha256-kZRFsH2Lu16T5zsRYe51nt3Exq3zPHfTtan4IfoNBy4=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    install -m0644 dist/toothbrush-card.js $out
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "toothbrush-card.js";
+
+  meta = {
+    changelog = "https://github.com/mtheli/toothbrush-card/releases/tag/${finalAttrs.src.tag}";
+    description = "Custom Lovelace card for electric toothbrushes supporting Oral-B, Philips Sonicare, Xiaomi and Laifen";
+    homepage = "https://github.com/mtheli/toothbrush-card";
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.mit;
+  };
+})
