From: "Ben Merritt" <ben@haradion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverbullet: 2.9.0 -> 2.10.0
Date: Sun, 09 Aug 2026 19:03:24 +0000
Message-ID: <550873.patch.dc1f5e282c15@nixpkgs.nixlore.dev>
In-Reply-To: <550873@nixpkgs.nixlore.dev>
References: <550873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550873/commits/dc1f5e282c15b9f67195082598db3acceaf89e7c
X-GitHub-Login: blm768
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/silverbullet.nix                  |  4 +-
 .../override-public-version.patch             | 43 ++++++++++++-------
 pkgs/by-name/si/silverbullet/package.nix      | 26 ++++-------
 pkgs/by-name/si/silverbullet/update.sh        |  2 +-
 4 files changed, 38 insertions(+), 37 deletions(-)

diff --git a/nixos/tests/silverbullet.nix b/nixos/tests/silverbullet.nix
index 95e1dbf9d715..d9a8fbb206c0 100644
--- a/nixos/tests/silverbullet.nix
+++ b/nixos/tests/silverbullet.nix
@@ -46,8 +46,8 @@
       SPACEDIR = "${nodes.configured.services.silverbullet.spaceDir}"
       configured.wait_for_unit("silverbullet.service")
       configured.wait_for_open_port(PORT)
-      assert int(configured.succeed(f"curl --max-time 5 -s -o /dev/null -w '%{{http_code}}' -XPUT -d 'test' --fail http://{ADDRESS}:{PORT}/test.md -H'Authorization: Bearer test'")) == 200
-      assert int(configured.fail(f"curl --max-time 5 -s -o /dev/null -w '%{{http_code}}' -XPUT -d 'test' --fail http://{ADDRESS}:{PORT}/test.md -H'Authorization: Bearer wrong'")) == 401
+      assert int(configured.succeed(f"curl --max-time 5 -s -o /dev/null -w '%{{http_code}}' --fail http://{ADDRESS}:{PORT}/.fs/index.md -H'Authorization: Bearer test'")) == 200
+      assert int(configured.fail(f"curl --max-time 5 -s -o /dev/null -w '%{{http_code}}' --fail http://{ADDRESS}:{PORT}/.fs/index.md -H'Authorization: Bearer wrong'")) == 401
       configured.succeed(f"test -d '{SPACEDIR}'")
     '';
 }
diff --git a/pkgs/by-name/si/silverbullet/override-public-version.patch b/pkgs/by-name/si/silverbullet/override-public-version.patch
index 9a1d7adf945f..38675f2a6135 100644
--- a/pkgs/by-name/si/silverbullet/override-public-version.patch
+++ b/pkgs/by-name/si/silverbullet/override-public-version.patch
@@ -1,9 +1,9 @@
-diff --git a/build/build_plugs.ts b/build/build_plugs.ts
-index e72beaaa..e0660eef 100644
---- a/build/build_plugs.ts
-+++ b/build/build_plugs.ts
-@@ -42,41 +42,15 @@ export async function buildPlugsAndLibraries(options?: {
-
+diff --git a/build/version.ts b/build/version.ts
+index 0b1a2159..5b8947b2 100644
+--- a/build/version.ts
++++ b/build/version.ts
+@@ -31,51 +31,16 @@ import { version } from "../version.ts";
+  */
  export function updateVersionFile(): Promise<void> {
    return new Promise<void>((resolve, reject) => {
 -    const gitProcess = spawn("git", ["describe", "--tags", "--long"], {
@@ -24,16 +24,26 @@ index e72beaaa..e0660eef 100644
 -        commitVersion = `${version}-${process.env.GITHUB_SHA || "unknown"}`;
 -      }
 -
--      const versionFilePath = "./public_version.ts";
--      // Write version to file with date in YYYY-MM-DDTHH-MM-SSZ format attached to the version
--      const versionContent = `export const publicVersion = "${commitVersion}-${new Date()
+-      // Keep the existing string when it was minted for this same commit, so
+-      // repeated builds stay byte-identical (see the note above).
+-      if (isForCommit(await readVersionFile(), commitVersion)) {
+-        resolve();
+-        return;
+-      }
+-
+-      // Attach the build date in YYYY-MM-DDTHH-MM-SSZ format to the version.
+-      const publicVersion = `${commitVersion}-${new Date()
 -        .toISOString()
 -        .split(".")[0]
 -        .replaceAll(":", "-")
--        .concat("Z")}";`;
+-        .concat("Z")}`;
 -
 -      try {
--        await writeFile(versionFilePath, versionContent, "utf-8");
+-        await writeFile(
+-          "./version.json",
+-          `${JSON.stringify({ version: publicVersion })}\n`,
+-          "utf-8",
+-        );
 -        resolve();
 -      } catch (err) {
 -        reject(err);
@@ -41,15 +51,16 @@ index e72beaaa..e0660eef 100644
 -    });
 -
 -    gitProcess.on("error", reject);
-+    const versionFilePath = "./public_version.ts";
-+    const versionContent = `export const publicVersion = "@version@";`;
-+
 +    try {
-+      writeFile(versionFilePath, versionContent, "utf-8");
++      writeFile(
++				"./version.json",
++				`${JSON.stringify({ version: "@version@" })}\n`,
++         "utf-8"
++       );
 +      resolve();
 +    } catch (err) {
 +      reject(err);
 +    }
    });
  }
-
+ 
diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
index 7233001a3c63..7afecde0f64c 100644
--- a/pkgs/by-name/si/silverbullet/package.nix
+++ b/pkgs/by-name/si/silverbullet/package.nix
@@ -2,30 +2,28 @@
   lib,
   fetchFromGitHub,
   buildNpmPackage,
-  buildGoModule,
   replaceVars,
+  rustPlatform,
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
-
-  subPackages = [ "." ];
+  cargoHash = "sha256-M/bX9oj76kmXGkCzvBJZMeI7/4UJ+yvz84KrysyPOLA=";
 
   frontend = buildNpmPackage {
     pname = "silverbullet-frontend";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-Twcv3I3scF09onJQdYsc1zOFzMFPOEyPF7VPYa7LBko=";
+    npmDepsHash = "sha256-We3K4jZGcC5Q1WBgEOKDKhn8M83srNLP3C36WCOX5Qs=";
 
     patches = [
       (replaceVars ./override-public-version.patch { inherit (finalAttrs) version; })
@@ -39,7 +37,7 @@ buildGoModule (finalAttrs: {
       runHook preInstall
 
       mkdir -p $out
-      cp -r client_bundle public_version.ts $out/
+      cp -r client_bundle version.json $out/
 
       runHook postInstall
     '';
@@ -47,15 +45,7 @@ buildGoModule (finalAttrs: {
 
   preBuild = ''
     cp -r ${finalAttrs.frontend}/client_bundle .
-    cp ${finalAttrs.frontend}/public_version.ts .
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 "$GOPATH/bin/silverbullet" $out/bin/silverbullet
-
-    runHook postInstall
+    cp ${finalAttrs.frontend}/version.json .
   '';
 
   passthru.updateScript = ./update.sh;
diff --git a/pkgs/by-name/si/silverbullet/update.sh b/pkgs/by-name/si/silverbullet/update.sh
index bc71173f4548..93cdb17818d0 100755
--- a/pkgs/by-name/si/silverbullet/update.sh
+++ b/pkgs/by-name/si/silverbullet/update.sh
@@ -5,4 +5,4 @@ set -euo pipefail
 
 nix-update silverbullet --src-only --override-filename
 update-source-version silverbullet --source-key=frontend.npmDeps --ignore-same-version
-update-source-version silverbullet --source-key=goModules --ignore-same-version
+update-source-version silverbullet --source-key=cargoDeps.vendorStaging --ignore-same-version
