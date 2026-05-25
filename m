From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matterjs-server: init at 0.7.1
Date: Mon, 25 May 2026 18:52:13 +0000
Message-ID: <524144.patch.c54222649135@nixpkgs.nixlore.dev>
In-Reply-To: <524144@nixpkgs.nixlore.dev>
References: <524144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524144/commits/c5422264913535678f7052c9db34edad45537467
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-4-7
---
 pkgs/by-name/ma/matterjs-server/package.nix | 73 +++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/ma/matterjs-server/package.nix

diff --git a/pkgs/by-name/ma/matterjs-server/package.nix b/pkgs/by-name/ma/matterjs-server/package.nix
new file mode 100644
index 000000000000..00e990d97da2
--- /dev/null
+++ b/pkgs/by-name/ma/matterjs-server/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  nodejs,
+  udev,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "matterjs-server";
+  version = "0.7.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "matter-js";
+    repo = "matterjs-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iWFhpPeqY3RVfIrZa+Y2KmwWIZtMtj8EjwjoWYaA/Ao=";
+  };
+
+  npmDepsHash = "sha256-ZjznhmsLavnLsNHNzH9IlZdLRMYpbLKz1q2O9A/ut+Y=";
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    versionCheckHook
+  ];
+
+  buildInputs = [ udev ];
+
+  preBuild = "npm run version -- --apply";
+
+  dontNpmInstall = true;
+
+  makeWrapperArgs = [
+    "--set"
+    "NODE_OPTIONS"
+    "--enable-source-maps"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    npm prune --omit=dev --no-save
+
+    mkdir -p $out/lib/matterjs-server
+    cp -r node_modules packages $out/lib/matterjs-server/
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/matterjs-server \
+      --add-flags "$out/lib/matterjs-server/packages/matter-server/dist/esm/MatterServer.js" \
+      "''${makeWrapperArgs[@]}"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Matter server based on Matter.js";
+    homepage = "https://github.com/matter-js/matterjs-server";
+    changelog = "https://github.com/matter-js/matterjs-server/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kranzes ];
+    mainProgram = "matterjs-server";
+    platforms = lib.platforms.linux;
+  };
+})
