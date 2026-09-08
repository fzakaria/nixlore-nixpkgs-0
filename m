From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] oneuptime-cli: init at 14.0.28
Date: Tue, 08 Sep 2026 14:27:34 +0000
Message-ID: <561283.patch.ad1484b15912@nixpkgs.nixlore.dev>
In-Reply-To: <561283@nixpkgs.nixlore.dev>
References: <561283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561283/commits/ad1484b1591288bc063a7393f8e19fc4087ade9e
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneuptime-cli/package.nix | 86 +++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/on/oneuptime-cli/package.nix

diff --git a/pkgs/by-name/on/oneuptime-cli/package.nix b/pkgs/by-name/on/oneuptime-cli/package.nix
new file mode 100644
index 000000000000..e81497010bae
--- /dev/null
+++ b/pkgs/by-name/on/oneuptime-cli/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  makeWrapper,
+  nodejs_26,
+  versionCheckHook,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "oneuptime-cli";
+  version = "14.0.28";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "OneUptime";
+    repo = "oneuptime";
+    tag = finalAttrs.version;
+    hash = "sha256-WeW9HxGNyR+Zh6M6e2lPgwHqHAjovxDROVsvYyEiY+s=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/CLI";
+
+  nodejs = nodejs_26;
+
+  npmDepsHash = "sha256-mD0vkKUQxujCqT+PHmBIRj8RKCGgF6H7xKNSFq1gqKk=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    versionCheckHook
+  ];
+
+  # unpackPhase only makes sourceRoot writable, and Common sits outside it.
+  postPatch = ''
+    chmod -R u+w ..
+  '';
+
+  # CLI depends on Common as `file:../Common`, so npm symlinks it rather than installing it.
+  preBuild = ''
+    (
+      cd ../Common
+      export npmDeps=${
+        fetchNpmDeps {
+          name = "oneuptime-common-npm-deps-${finalAttrs.version}";
+          src = "${finalAttrs.src}/packages/Common";
+          hash = "sha256-4Wew9NXz1ieeyKWDEQrxIr0aNP8n2TtPB5ynIiuy+Po=";
+        }
+      }
+      npmConfigHook
+    )
+  '';
+
+  # Common is TypeScript only, so the CLI runs through ts-node like upstream's `npm start`.
+  dontNpmBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d $out/lib/oneuptime
+    cp -a ../Common $out/lib/oneuptime/Common
+    cp -a . $out/lib/oneuptime/CLI
+
+    # No --chdir: the CLI only reads ~/.oneuptime. But node resolves --require
+    # and ts-node resolves tsconfig.json from the cwd, so give both absolute paths.
+    makeWrapper ${lib.getExe nodejs_26} $out/bin/oneuptime \
+      --add-flags "--require $out/lib/oneuptime/CLI/node_modules/ts-node/register $out/lib/oneuptime/CLI/Index.ts" \
+      --set TS_NODE_PROJECT $out/lib/oneuptime/CLI/tsconfig.json \
+      --set TS_NODE_TRANSPILE_ONLY 1
+
+    runHook postInstall
+  '';
+
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Command-line interface for managing OneUptime resources";
+    homepage = "https://github.com/OneUptime/oneuptime";
+    changelog = "https://github.com/OneUptime/oneuptime/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    mainProgram = "oneuptime";
+    platforms = lib.platforms.linux;
+  };
+})
