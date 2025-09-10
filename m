From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.navbar-card: init at 0.18.1
Date: Wed, 10 Sep 2025 03:27:35 +0000
Message-ID: <441658.patch.8faddff2c4d7@nixpkgs.nixlore.dev>
In-Reply-To: <441658@nixpkgs.nixlore.dev>
References: <441658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441658/commits/8faddff2c4d704dcb40ea577112a0d7949294d1d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../navbar-card/package.nix                   | 110 ++++++++++++++++++
 1 file changed, 110 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
new file mode 100644
index 000000000000..1e79b62731be
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bun,
+  nodejs-slim,
+  writableTmpDirAsHomeHook,
+}:
+
+let
+  pname = "navbar-card";
+  version = "0.18.1";
+
+  src = fetchFromGitHub {
+    owner = "joseluis9595";
+    repo = "lovelace-navbar-card";
+    tag = "v${version}";
+    hash = "sha256-uw90tm8KI7tqZwMNaRuxuIKVXhCLe0wVNisk91jLwwk=";
+  };
+
+  # Create node_modules as a separate derivation
+  node_modules = stdenv.mkDerivation {
+    pname = "${pname}-node_modules";
+    inherit version src;
+
+    nativeBuildInputs = [
+      bun
+      writableTmpDirAsHomeHook
+    ];
+
+    dontConfigure = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+
+      bun install \
+        --force \
+        --frozen-lockfile \
+        --ignore-scripts \
+        --no-progress \
+        --production
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/node_modules
+      cp -R ./node_modules $out
+
+      runHook postInstall
+    '';
+
+    # Required else we get errors that our fixed-output derivation references store paths
+    dontFixup = true;
+
+    outputHash = "sha256-enQSr+HAnoIk2NiuKDx4fmFnIrG0tg23QImicQqDgpk=";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+
+in
+stdenv.mkDerivation {
+  inherit pname version src;
+
+  nativeBuildInputs = [
+    bun
+    nodejs-slim
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    # Copy node_modules from the separate derivation
+    cp -R ${node_modules}/node_modules .
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Build the project using bun
+    bun build src/navbar-card.ts --outfile=dist/navbar-card.js --target=browser
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp ./dist/navbar-card.js $out
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "navbar-card.js";
+
+  meta = {
+    description = "Navbar Card for Home Assistant's Lovelace UI - easily navigate through dashboards";
+    homepage = "https://github.com/joseluis9595/lovelace-navbar-card";
+    changelog = "https://github.com/joseluis9595/lovelace-navbar-card/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
