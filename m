From: "Manuel Sanchez Pinar" <aomanu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverbullet: 2.9.0 -> 2.10.0
Date: Sun, 23 Aug 2026 17:25:37 +0000
Message-ID: <555805.patch.d92ae8b582bf@nixpkgs.nixlore.dev>
In-Reply-To: <555805@nixpkgs.nixlore.dev>
References: <555805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555805/commits/d92ae8b582bffba71d8d9423825d876c9f7d7a28
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/silverbullet.nix        |  2 +-
 nixos/tests/silverbullet.nix                  |  4 +-
 .../override-public-version.patch             | 55 ----------------
 .../si/silverbullet/override-version.patch    | 64 +++++++++++++++++++
 pkgs/by-name/si/silverbullet/package.nix      | 41 ++++++------
 pkgs/by-name/si/silverbullet/update.sh        |  2 +-
 6 files changed, 87 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/by-name/si/silverbullet/override-public-version.patch
 create mode 100644 pkgs/by-name/si/silverbullet/override-version.patch

diff --git a/nixos/modules/services/web-apps/silverbullet.nix b/nixos/modules/services/web-apps/silverbullet.nix
index 6d14842ebebc..3adb51dfd782 100644
--- a/nixos/modules/services/web-apps/silverbullet.nix
+++ b/nixos/modules/services/web-apps/silverbullet.nix
@@ -83,7 +83,7 @@ in
       extraArgs = lib.mkOption {
         type = lib.types.listOf lib.types.str;
         default = [ ];
-        example = [ "--db /path/to/silverbullet.db" ];
+        example = [ "--single" ];
         description = "Extra arguments passed to silverbullet.";
       };
     };
diff --git a/nixos/tests/silverbullet.nix b/nixos/tests/silverbullet.nix
index 95e1dbf9d715..d713d7a4c995 100644
--- a/nixos/tests/silverbullet.nix
+++ b/nixos/tests/silverbullet.nix
@@ -46,8 +46,8 @@
       SPACEDIR = "${nodes.configured.services.silverbullet.spaceDir}"
       configured.wait_for_unit("silverbullet.service")
       configured.wait_for_open_port(PORT)
-      assert int(configured.succeed(f"curl --max-time 5 -s -o /dev/null -w '%{{http_code}}' -XPUT -d 'test' --fail http://{ADDRESS}:{PORT}/test.md -H'Authorization: Bearer test'")) == 200
-      assert int(configured.fail(f"curl --max-time 5 -s -o /dev/null -w '%{{http_code}}' -XPUT -d 'test' --fail http://{ADDRESS}:{PORT}/test.md -H'Authorization: Bearer wrong'")) == 401
+      assert int(configured.succeed(f"curl --max-time 5 -s -o /dev/null -w '%{{http_code}}' -XPUT -d 'test' --fail http://{ADDRESS}:{PORT}/.fs/test.md -H'Authorization: Bearer test'")) == 200
+      assert int(configured.fail(f"curl --max-time 5 -s -o /dev/null -w '%{{http_code}}' -XPUT -d 'test' --fail http://{ADDRESS}:{PORT}/.fs/test.md -H'Authorization: Bearer wrong'")) == 401
       configured.succeed(f"test -d '{SPACEDIR}'")
     '';
 }
diff --git a/pkgs/by-name/si/silverbullet/override-public-version.patch b/pkgs/by-name/si/silverbullet/override-public-version.patch
deleted file mode 100644
index 9a1d7adf945f..000000000000
--- a/pkgs/by-name/si/silverbullet/override-public-version.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-diff --git a/build/build_plugs.ts b/build/build_plugs.ts
-index e72beaaa..e0660eef 100644
---- a/build/build_plugs.ts
-+++ b/build/build_plugs.ts
-@@ -42,41 +42,15 @@ export async function buildPlugsAndLibraries(options?: {
-
- export function updateVersionFile(): Promise<void> {
-   return new Promise<void>((resolve, reject) => {
--    const gitProcess = spawn("git", ["describe", "--tags", "--long"], {
--      stdio: ["ignore", "pipe", "pipe"],
--    });
--
--    let stdout = "";
--
--    gitProcess.stdout?.on("data", (data) => {
--      stdout += data.toString();
--    });
--
--    gitProcess.on("close", async (code) => {
--      let commitVersion = stdout.trim();
--
--      if (!commitVersion || code !== 0) {
--        // Probably no valid .git repo, fallback to GITHUB_SHA env var (used in CI)
--        commitVersion = `${version}-${process.env.GITHUB_SHA || "unknown"}`;
--      }
--
--      const versionFilePath = "./public_version.ts";
--      // Write version to file with date in YYYY-MM-DDTHH-MM-SSZ format attached to the version
--      const versionContent = `export const publicVersion = "${commitVersion}-${new Date()
--        .toISOString()
--        .split(".")[0]
--        .replaceAll(":", "-")
--        .concat("Z")}";`;
--
--      try {
--        await writeFile(versionFilePath, versionContent, "utf-8");
--        resolve();
--      } catch (err) {
--        reject(err);
--      }
--    });
--
--    gitProcess.on("error", reject);
-+    const versionFilePath = "./public_version.ts";
-+    const versionContent = `export const publicVersion = "@version@";`;
-+
-+    try {
-+      writeFile(versionFilePath, versionContent, "utf-8");
-+      resolve();
-+    } catch (err) {
-+      reject(err);
-+    }
-   });
- }
-
diff --git a/pkgs/by-name/si/silverbullet/override-version.patch b/pkgs/by-name/si/silverbullet/override-version.patch
new file mode 100644
index 000000000000..4a845c64ee5c
--- /dev/null
+++ b/pkgs/by-name/si/silverbullet/override-version.patch
@@ -0,0 +1,64 @@
+diff --git a/build/version.ts b/build/version.ts
+index 0b1a2159..1234abcd 100644
+--- a/build/version.ts
++++ b/build/version.ts
+@@ -31,51 +31,15 @@
+  */
+ export function updateVersionFile(): Promise<void> {
+   return new Promise<void>((resolve, reject) => {
+-    const gitProcess = spawn("git", ["describe", "--tags", "--long"], {
+-      stdio: ["ignore", "pipe", "pipe"],
+-    });
++    const versionFilePath = "./version.json";
++    const versionContent = `${JSON.stringify({ version: "@version@" })}\n`;
+ 
+-    let stdout = "";
+-
+-    gitProcess.stdout?.on("data", (data) => {
+-      stdout += data.toString();
+-    });
+-
+-    gitProcess.on("close", async (code) => {
+-      let commitVersion = stdout.trim();
+-
+-      if (!commitVersion || code !== 0) {
+-        // Probably no valid .git repo, fallback to GITHUB_SHA env var (used in CI)
+-        commitVersion = `${version}-${process.env.GITHUB_SHA || "unknown"}`;
+-      }
+-
+-      // Keep the existing string when it was minted for this same commit, so
+-      // repeated builds stay byte-identical (see the note above).
+-      if (isForCommit(await readVersionFile(), commitVersion)) {
+-        resolve();
+-        return;
+-      }
+-
+-      // Attach the build date in YYYY-MM-DDTHH-MM-SSZ format to the version.
+-      const publicVersion = `${commitVersion}-${new Date()
+-        .toISOString()
+-        .split(".")[0]
+-        .replaceAll(":", "-")
+-        .concat("Z")}`;
+-
+-      try {
+-        await writeFile(
+-          "./version.json",
+-          `${JSON.stringify({ version: publicVersion })}\n`,
+-          "utf-8",
+-        );
+-        resolve();
+-      } catch (err) {
+-        reject(err);
+-      }
+-    });
+-
+-    gitProcess.on("error", reject);
++    try {
++      writeFile(versionFilePath, versionContent, "utf-8");
++      resolve();
++    } catch (err) {
++      reject(err);
++    }
+   });
+ }
+ 
diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
index 7233001a3c63..5ed61b59808d 100644
--- a/pkgs/by-name/si/silverbullet/package.nix
+++ b/pkgs/by-name/si/silverbullet/package.nix
@@ -2,44 +2,45 @@
   lib,
   fetchFromGitHub,
   buildNpmPackage,
-  buildGoModule,
+  rustPlatform,
   replaceVars,
+  versionCheckHook,
 }:
 
-buildGoModule (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "silverbullet";
-  version = "2.9.0";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "silverbulletmd";
     repo = "silverbullet";
     rev = finalAttrs.version;
-    hash = "sha256-XQ0OKkiQrrmwmdGXk3dcim/2qosenF3EG2lkglQQ/iY=";
+    hash = "sha256-tcn0NrABLnX22OWJ3PzYJ5xbTLyNH5p6JtJ6CujkpQQ=";
   };
 
-  vendorHash = "sha256-8zZlhVptJq8y3k2DBghJ0lPNcIcaZYkrxN67b6dNBPs=";
+  cargoHash = "sha256-M/bX9oj76kmXGkCzvBJZMeI7/4UJ+yvz84KrysyPOLA=";
 
-  subPackages = [ "." ];
+  cargoBuildFlags = [
+    "-p"
+    "silverbullet"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
 
   frontend = buildNpmPackage {
     pname = "silverbullet-frontend";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-Twcv3I3scF09onJQdYsc1zOFzMFPOEyPF7VPYa7LBko=";
+    npmDepsHash = "sha256-We3K4jZGcC5Q1WBgEOKDKhn8M83srNLP3C36WCOX5Qs=";
 
     patches = [
-      (replaceVars ./override-public-version.patch { inherit (finalAttrs) version; })
+      (replaceVars ./override-version.patch { inherit (finalAttrs) version; })
     ];
 
-    postBuild = ''
-      npm run build:plug-compile
-    '';
-
     installPhase = ''
       runHook preInstall
 
       mkdir -p $out
-      cp -r client_bundle public_version.ts $out/
+      cp -r client_bundle version.json $out/
 
       runHook postInstall
     '';
@@ -47,21 +48,17 @@ buildGoModule (finalAttrs: {
 
   preBuild = ''
     cp -r ${finalAttrs.frontend}/client_bundle .
-    cp ${finalAttrs.frontend}/public_version.ts .
+    cp ${finalAttrs.frontend}/version.json .
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 "$GOPATH/bin/silverbullet" $out/bin/silverbullet
-
-    runHook postInstall
-  '';
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
 
   passthru.updateScript = ./update.sh;
 
   meta = {
-    changelog = "https://github.com/silverbulletmd/silverbullet/blob/${finalAttrs.version}/website/CHANGELOG.md";
+    changelog = "https://github.com/silverbulletmd/silverbullet/blob/${finalAttrs.version}/docs/CHANGELOG.md";
     description = "Open-source, self-hosted, offline-capable Personal Knowledge Management (PKM) web application";
     homepage = "https://silverbullet.md";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/si/silverbullet/update.sh b/pkgs/by-name/si/silverbullet/update.sh
index bc71173f4548..93cdb17818d0 100755
--- a/pkgs/by-name/si/silverbullet/update.sh
+++ b/pkgs/by-name/si/silverbullet/update.sh
@@ -5,4 +5,4 @@ set -euo pipefail
 
 nix-update silverbullet --src-only --override-filename
 update-source-version silverbullet --source-key=frontend.npmDeps --ignore-same-version
-update-source-version silverbullet --source-key=goModules --ignore-same-version
+update-source-version silverbullet --source-key=cargoDeps.vendorStaging --ignore-same-version
