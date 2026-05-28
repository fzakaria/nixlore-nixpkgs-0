From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openems-ui: init at 2026.5.0
Date: Thu, 28 May 2026 17:43:02 +0000
Message-ID: <525265.patch.176e8c59b0dd@nixpkgs.nixlore.dev>
In-Reply-To: <525265@nixpkgs.nixlore.dev>
References: <525265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525265/commits/176e8c59b0dd1a751edb36930f62d7add1e4aa34
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openems-ui/package.nix | 72 ++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/op/openems-ui/package.nix

diff --git a/pkgs/by-name/op/openems-ui/package.nix b/pkgs/by-name/op/openems-ui/package.nix
new file mode 100644
index 000000000000..74d8a896c262
--- /dev/null
+++ b/pkgs/by-name/op/openems-ui/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildNpmPackage,
+  pkg-config,
+  vips,
+  openems-edge,
+  websocket-port ? 8082,
+  ...
+}:
+buildNpmPackage (finalAttrs: {
+
+  pname = "openems-ui";
+
+  inherit (openems-edge)
+    version
+    src
+    ;
+
+  sourceRoot = "${finalAttrs.src.name}/ui";
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  npmDepsHash = "sha256-PNAU5MYJTjjUaqYG4Y10YhEQmT79TCpByezItHRb7qc=";
+
+  nativeBuildInputs = [
+    pkg-config
+    vips
+  ];
+
+  buildInputs = [
+    vips
+  ];
+
+  dontNpmBuild = true;
+
+  postPatch = ''
+    # Disable font inlining, which is impure
+    substituteInPlace angular.json \
+      --replace-fail '"fonts": true' '"fonts": false'
+  ''
+  # The openems-ui build configurations hardcode the websocket ports.
+  # To allow for customisation, we have to replace it in the source.
+  # 8082 is the default port of the openems,openems-backend-prod,prod configuration.
+  + (lib.optionalString (websocket-port != 8082) ''
+    substituteInPlace src/themes/openems/environments/backend-prod.ts \
+      --replace-fail ':8082' ':${toString websocket-port}'
+  '');
+
+  buildPhase = ''
+    runHook preBuild
+    mkdir -p $out/share/openems-ui
+    node_modules/.bin/ng build \
+      --configuration "openems,prod" \
+      --output-path $out/share/openems-ui
+    runHook postBuild
+  '';
+
+  doInstall = false;
+
+  meta = {
+    description = "Open energy management system (UI component)";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://openems.io/";
+    changelog = "https://github.com/openems/openems/releases/tag/${finalAttrs.version}";
+    maintainers = [ lib.maintainers.mrcjkb ];
+    mainProgram = "openems-ui";
+    platforms = lib.platforms.all;
+  };
+
+})
