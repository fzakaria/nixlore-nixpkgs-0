From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.simple-swipe-card: init at 3.1.0
Date: Mon, 19 Oct 2026 20:15:09 +0000
Message-ID: <576100.patch.453357f50605@nixpkgs.nixlore.dev>
In-Reply-To: <576100@nixpkgs.nixlore.dev>
References: <576100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576100/commits/453357f50605d5682939c5bf157f3f4732fddf4b
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../simple-swipe-card/package.nix             | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/simple-swipe-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/simple-swipe-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/simple-swipe-card/package.nix
new file mode 100644
index 000000000000..744e2cbc4aba
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/simple-swipe-card/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "simple-swipe-card";
+  version = "3.1.0";
+
+  src = fetchFromGitHub {
+    owner = "nutteloost";
+    repo = "simple-swipe-card";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-V1u+XFimwCtKrCD3LcNF7jwszRpYj+nLg2Lx59riHeE=";
+  };
+
+  npmDepsHash = "sha256-mvJe3DEZ/8bxy54uHdNLWxF6+Gzim7K4UcJKelD+kT8=";
+
+  # drop the prebuilt bundle checked into the repo, so the build regenerates it
+  postPatch = ''
+    rm build/simple-swipe-card.js
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    NODE_ENV=production MINIFY=true npx rollup -c
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 build/simple-swipe-card.js $out/simple-swipe-card.js
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Swipeable container for multiple cards with touch and mouse gestures";
+    homepage = "https://github.com/nutteloost/simple-swipe-card";
+    changelog = "https://github.com/nutteloost/simple-swipe-card/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
