From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.my-cards: init at 2.3.1
Date: Mon, 19 Oct 2026 11:29:03 +0000
Message-ID: <575964.patch.c3cb2b62da40@nixpkgs.nixlore.dev>
In-Reply-To: <575964@nixpkgs.nixlore.dev>
References: <575964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575964/commits/c3cb2b62da40538d9a5ce9e6dba1e2bfb05d985b
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../my-cards/package.nix                      | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/my-cards/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/my-cards/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/my-cards/package.nix
new file mode 100644
index 000000000000..58887ab50ddb
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/my-cards/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "my-cards";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    owner = "AnthonMS";
+    repo = "my-cards";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-H67EA8zDGNZ9EK+w3Vgb/0NvTdqxmUL177ggS8D8Cz8=";
+  };
+
+  npmDepsHash = "sha256-ia9Z65Pvupt37otSLyj0mNFakg5Cl/huIbso4QYc1NA=";
+
+  # drop the prebuilt bundles checked into the repo, so the build regenerates them
+  postPatch = ''
+    rm -r dist
+  '';
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    npm test
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out dist/*.js
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Bundle of custom Lovelace cards: my-slider, my-slider-v2 and my-button";
+    homepage = "https://github.com/AnthonMS/my-cards";
+    changelog = "https://github.com/AnthonMS/my-cards/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
