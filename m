From: "thegrayarea" <tga@the.smallinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docmost: init at 0.97.0
Date: Fri, 30 Oct 2026 03:47:29 +0000
Message-ID: <580800.patch.b55f80792b04@nixpkgs.nixlore.dev>
In-Reply-To: <580800@nixpkgs.nixlore.dev>
References: <580800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580800/commits/b55f80792b0451af60576b38634e239e05928b4d
X-GitHub-Login: tgarea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docmost/bcrypt-lib.nix |  49 +++++++++++
 pkgs/by-name/do/docmost/package.nix    | 115 +++++++++++++++++++++++++
 2 files changed, 164 insertions(+)
 create mode 100644 pkgs/by-name/do/docmost/bcrypt-lib.nix
 create mode 100644 pkgs/by-name/do/docmost/package.nix

diff --git a/pkgs/by-name/do/docmost/bcrypt-lib.nix b/pkgs/by-name/do/docmost/bcrypt-lib.nix
new file mode 100644
index 000000000000..d8ecf08783bc
--- /dev/null
+++ b/pkgs/by-name/do/docmost/bcrypt-lib.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  node-pre-gyp,
+}:
+let
+  version = "5.1.1";
+in
+buildNpmPackage {
+  pname = "bcrypt-lib";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "kelektiv";
+    repo = "node.bcrypt.js";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-mgfYEgvgC5JwgUhU8Kn/f1D7n9ljnIODkKotEcxQnDQ=";
+  };
+
+  npmDepsHash = "sha256-CPXZ/yLEjTBIyTPVrgCvb+UGZJ6yRZUJOvBSZpLSABY=";
+
+  nativeBuildInputs = [
+    node-pre-gyp
+  ];
+
+  npmBuildScript = "install";
+
+  buildPhase = ''
+    runHook preBuild
+    node-pre-gyp install --build-from-source
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp -r lib -t $out
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Library that helps with hashing passwords";
+    homepage = "https://github.com/kelektiv/node.bcrypt.js";
+    license = with lib.licenses; [ mit ];
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+}
diff --git a/pkgs/by-name/do/docmost/package.nix b/pkgs/by-name/do/docmost/package.nix
new file mode 100644
index 000000000000..a541dad451ae
--- /dev/null
+++ b/pkgs/by-name/do/docmost/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  callPackage,
+  stdenv,
+  fetchFromGitHub,
+  nodejs_26,
+  pnpm_12,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  faketty,
+  makeBinaryWrapper,
+  jq,
+}:
+let
+  bcrypt-lib = callPackage ./bcrypt-lib.nix { };
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "docmost";
+  version = "0.97.0";
+
+  src = fetchFromGitHub {
+    owner = "docmost";
+    repo = "docmost";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-dLueq/8dmhjQnvsPsCmsmnll32JIOI5+sOFhFh19J+Y=";
+  };
+
+  outputs = [
+    "out"
+    "client"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    nodejs_26
+    pnpmConfigHook
+    pnpm_12
+    # See https://github.com/nrwl/nx/issues/22445 for why this is necessary
+    faketty
+    makeBinaryWrapper
+    jq
+  ];
+
+  pnpmWorkspaces = [
+    "@docmost/editor-ext"
+    "client"
+    "server"
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    pnpm = pnpm_12;
+    fetcherVersion = 4;
+    hash = "sha256-ONx4lcG5xRu43fv+mfugJ5PcnqiIM6wYf/yG4LH4fwI=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    faketty pnpm install --no-frozen-lockfile
+    faketty pnpm exec nx run @docmost/editor-ext:build
+    faketty pnpm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    mkdir -p $client
+    cp -r apps/client/dist $client
+    mkdir -p $out/apps
+    cp -r apps/client $out/apps/client
+
+    mkdir -p $out/apps
+    cp -r apps/server $out/apps/server
+
+    mkdir -p $out/packages
+    cp -r packages/base-formula $out/packages/base-formula
+    cp -r packages/editor-ext $out/packages/editor-ext
+
+    mkdir -p $out/bin
+    cp -r apps/server/dist $out/dist
+    cp -r node_modules $out/node_modules
+
+    makeWrapper ${lib.getExe nodejs_26} $out/bin/docmost \
+      --add-flags "$out/dist/main.js"
+  '';
+
+  postFixup = ''
+    # Fix bcrypt node module
+    install -D ${bcrypt-lib}/lib/binding/napi-v3/bcrypt_lib.node -t $out/node_modules/.pnpm/bcrypt@${bcrypt-lib.version}/node_modules/bcrypt/lib/binding/napi-v3
+  '';
+
+  passthru.bcrypt-lib = bcrypt-lib;
+
+  meta = {
+    description = "https://docmost.com/";
+    homepage = "https://github.com/docmost/docmost";
+    changelog = "https://github.com/docmost/docmost/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [ agpl3Only ];
+    maintainers = with lib.maintainers; [
+      pluiedev
+      thegrayarea
+    ];
+    inherit (nodejs_26.meta) platforms;
+    mainProgram = "docmost";
+  };
+})
