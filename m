From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-lovelace-modules.toothbrush-card: init at 0.38.0
Date: Tue, 03 Nov 2026 00:58:32 +0000
Message-ID: <582493.patch.41ed3516a55b@nixpkgs.nixlore.dev>
In-Reply-To: <582493@nixpkgs.nixlore.dev>
References: <582493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582493/commits/41ed3516a55b86bf9b2f2169c8fa5d16c0b14b3e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../toothbrush-card/package.nix               | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
new file mode 100644
index 000000000000..ec356d2f12eb
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "toothbrush-card";
+  version = "0.38.0";
+
+  src = fetchFromGitHub {
+    owner = "mtheli";
+    repo = "toothbrush-card";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7ypkuluP8YqnPQXQPf0COoMGLFaEz2/YfWVnldJPTVI=";
+  };
+
+  npmDepsHash = "sha256-kZRFsH2Lu16T5zsRYe51nt3Exq3zPHfTtan4IfoNBy4=";
+
+  postPatch = ''
+    # do not embed build time
+    substituteInPlace scripts/gen_build_info.mjs \
+      --replace-fail 'new Date().toISOString()' 'new Date(0).toISOString()'
+  '';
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
