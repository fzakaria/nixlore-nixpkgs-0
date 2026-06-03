From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.lovelace-expander-card: init at 0.1.5
Date: Wed, 03 Jun 2026 02:36:20 +0000
Message-ID: <527381.patch.a7f981958218@nixpkgs.nixlore.dev>
In-Reply-To: <527381@nixpkgs.nixlore.dev>
References: <527381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527381/commits/a7f9819582188e6eca7114c5ded89abba0060369
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lovelace-expander-card/package.nix        | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/lovelace-expander-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/lovelace-expander-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/lovelace-expander-card/package.nix
new file mode 100644
index 000000000000..3c349b0a31e5
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/lovelace-expander-card/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_10,
+  nodejs,
+}:
+let
+  pnpm = pnpm_10;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "lovelace-expander-card";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "Alia5";
+    repo = "lovelace-expander-card";
+    tag = finalAttrs.version;
+    hash = "sha256-D76gZR2yEZJrfaesomrpyMg/OPRfVjdDUwcl0EqqNmg=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 3;
+    hash = "sha256-L+lLJICyh7BhW9CF0+yhYginUx95EQ4de9gXQl8XmOo=";
+  };
+
+  nativeBuildInputs = [
+    pnpmConfigHook
+    pnpm
+    nodejs
+  ];
+
+  # Upstream tries to get the version via git; since Nix' fetchers don't give us
+  # the .git directory this'll fail, so we provide it manually
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail 'VERSION=$(git describe --tags)' 'VERSION=${finalAttrs.version}'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"
+    cp dist/*.js "$out"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Home Assistant Lovelace card that wraps other cards in a collapsible expander";
+    homepage = "https://github.com/Alia5/lovelace-expander-card";
+    changelog = "https://github.com/Alia5/lovelace-expander-card/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kilyanni ];
+    platforms = lib.platforms.all;
+  };
+})
