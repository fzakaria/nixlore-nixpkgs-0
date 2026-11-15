From: "Jerryx0709" <hujerryx77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonwave: init at 1.4.2
Date: Sun, 15 Nov 2026 16:40:57 +0000
Message-ID: <588659.patch.4c202c6c9039@nixpkgs.nixlore.dev>
In-Reply-To: <588659@nixpkgs.nixlore.dev>
References: <588659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588659/commits/4c202c6c9039981dbee61f3d87f37ac9812e01ba
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nix-runtime-paths-and-permissions.patch   | 49 ++++++++++++
 pkgs/by-name/mo/moonwave/package.nix          | 79 +++++++++++++++++++
 2 files changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/mo/moonwave/nix-runtime-paths-and-permissions.patch
 create mode 100644 pkgs/by-name/mo/moonwave/package.nix

diff --git a/pkgs/by-name/mo/moonwave/nix-runtime-paths-and-permissions.patch b/pkgs/by-name/mo/moonwave/nix-runtime-paths-and-permissions.patch
new file mode 100644
index 000000000000..e8a7af3e6566
--- /dev/null
+++ b/pkgs/by-name/mo/moonwave/nix-runtime-paths-and-permissions.patch
@@ -0,0 +1,49 @@
+diff --git a/src/binary.ts b/src/binary.ts
+index 1f3bff0..7c5e6f8 100644
+--- a/src/binary.ts
++++ b/src/binary.ts
+@@ -118,7 +118,7 @@ async function downloadBinary(binaryPath: string) {
+ }
+ 
+ export async function getBinaryPath() {
+-  if (process.env.MOONWAVE_DEV) {
++  if (process.env.MOONWAVE_EXTRACTOR_PATH) {
+     const extractorPath =
+       process.env.MOONWAVE_EXTRACTOR_PATH || "moonwave-extractor"
+     console.log(`Moonwave: Using development extractor path: ${extractorPath}`)
+diff --git a/src/prepareProject.ts b/src/prepareProject.ts
+index f6cd9e4..a6fddcf 100644
+--- a/src/prepareProject.ts
++++ b/src/prepareProject.ts
+@@ -391,6 +391,22 @@ export function prepareProject(
+   const folderName = projectDir.split(path.sep).slice(-1)[0] ?? "unknown"
+   const tempDir = path.join(cachedir("moonwave"), folderName)
+ 
++  const MakeCacheWritable = (target: string): void => {
++    if (!fs.existsSync(target)) return
++    const info = fs.lstatSync(target)
++    if (info.isSymbolicLink()) return
++    fs.chmodSync(target, info.mode | 0o200)
++    if (info.isDirectory()) {
++      for (const name of fs.readdirSync(target)) {
++        if (name !== "node_modules") {
++          MakeCacheWritable(path.join(target, name))
++        }
++      }
++    }
++  }
++
++  MakeCacheWritable(tempDir)
++
+   if (
+     (options.install && fs.existsSync(tempDir)) ||
+     needsCompleteRebuild(tempDir)
+@@ -408,6 +424,8 @@ export function prepareProject(
+   if (!options.skipRootCopy) {
+     fs.copySync(ROOT_PATH, tempDir)
+ 
++    MakeCacheWritable(tempDir)
++
+     const moonwavePluginPath = process.env.MOONWAVE_PLUGIN_PATH
+ 
+     if (process.env.MOONWAVE_DEV || moonwavePluginPath) {
diff --git a/pkgs/by-name/mo/moonwave/package.nix b/pkgs/by-name/mo/moonwave/package.nix
new file mode 100644
index 000000000000..c22c51bdbd60
--- /dev/null
+++ b/pkgs/by-name/mo/moonwave/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildNpmPackage,
+  rustPlatform,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  nodejs,
+  git,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "moonwave";
+  version = "1.4.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "evaera";
+    repo = "moonwave";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aaNNHvvoJ3SKIiT48iJ7aNdBiNadpM/aOBjyiitjJzQ=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/cli";
+
+  npmDepsHash = "sha256-i8AWDjrSMIMaHRM7nDiQwf703M1i0BZepRE3Occ5i8g=";
+  npmBuildScript = "tsc";
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  # Fix for moonwave copied templates from nix store being read-only due to nature of nix
+  patches = [ ./nix-runtime-paths-and-permissions.patch ];
+
+  postFixup = ''
+    wrapProgram "$out/bin/moonwave" \
+      --set MOONWAVE_EXTRACTOR_PATH "${lib.getExe finalAttrs.passthru.extractor}" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          nodejs
+          git
+        ]
+      }
+  '';
+
+  passthru.extractor = rustPlatform.buildRustPackage {
+    pname = "moonwave-extractor";
+    inherit (finalAttrs) version src;
+    __structuredAttrs = true;
+
+    sourceRoot = "${finalAttrs.src.name}/extractor";
+
+    cargoHash = "sha256-AX6otL0rJKlHWSz0hEtw/7Oy1rfywqHuZRaPx5jX/TA=";
+
+    meta = {
+      description = "Extractor for moonwave to extract documentation from Lua source comments";
+      license = lib.licenses.mpl20;
+      mainProgram = "moonwave-extractor";
+    };
+  };
+
+  meta = {
+    description = "Generate documentation from comments in Lua source code";
+    # Source repo has two different licenses, mpl20 and mit.
+    license = [
+      lib.licenses.mpl20
+      lib.licenses.mit
+    ];
+    homepage = "https://eryn.io/moonwave/";
+    changelog = "https://github.com/evaera/moonwave/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = "moonwave";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    maintainers = with lib.maintainers; [ jerryx77 ];
+  };
+})
