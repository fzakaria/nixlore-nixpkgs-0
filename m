From: "Erik G" <erikgoldenstein@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverbullet: 2.10.0 -> 2.11.0
Date: Sat, 19 Sep 2026 20:57:35 +0000
Message-ID: <565044.patch.a12f0e6a5a3d@nixpkgs.nixlore.dev>
In-Reply-To: <565044@nixpkgs.nixlore.dev>
References: <565044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565044/commits/a12f0e6a5a3d0f3d4407c9603253510176686877
X-GitHub-Login: erikgoldenstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silverbullet/override-version.patch | 10 +++-------
 pkgs/by-name/si/silverbullet/package.nix            |  8 ++++----
 2 files changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/si/silverbullet/override-version.patch b/pkgs/by-name/si/silverbullet/override-version.patch
index 4a845c64ee5c..054dc85983fd 100644
--- a/pkgs/by-name/si/silverbullet/override-version.patch
+++ b/pkgs/by-name/si/silverbullet/override-version.patch
@@ -2,7 +2,7 @@ diff --git a/build/version.ts b/build/version.ts
 index 0b1a2159..1234abcd 100644
 --- a/build/version.ts
 +++ b/build/version.ts
-@@ -31,51 +31,15 @@
+@@ -10,47 +10,15 @@
   */
  export function updateVersionFile(): Promise<void> {
    return new Promise<void>((resolve, reject) => {
@@ -11,7 +11,7 @@ index 0b1a2159..1234abcd 100644
 -    });
 +    const versionFilePath = "./version.json";
 +    const versionContent = `${JSON.stringify({ version: "@version@" })}\n`;
- 
+
 -    let stdout = "";
 -
 -    gitProcess.stdout?.on("data", (data) => {
@@ -22,18 +22,14 @@ index 0b1a2159..1234abcd 100644
 -      let commitVersion = stdout.trim();
 -
 -      if (!commitVersion || code !== 0) {
--        // Probably no valid .git repo, fallback to GITHUB_SHA env var (used in CI)
 -        commitVersion = `${version}-${process.env.GITHUB_SHA || "unknown"}`;
 -      }
 -
--      // Keep the existing string when it was minted for this same commit, so
--      // repeated builds stay byte-identical (see the note above).
 -      if (isForCommit(await readVersionFile(), commitVersion)) {
 -        resolve();
 -        return;
 -      }
 -
--      // Attach the build date in YYYY-MM-DDTHH-MM-SSZ format to the version.
 -      const publicVersion = `${commitVersion}-${new Date()
 -        .toISOString()
 -        .split(".")[0]
@@ -61,4 +57,4 @@ index 0b1a2159..1234abcd 100644
 +    }
    });
  }
- 
+
diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
index 5ed61b59808d..b445e8420889 100644
--- a/pkgs/by-name/si/silverbullet/package.nix
+++ b/pkgs/by-name/si/silverbullet/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "silverbullet";
-  version = "2.10.0";
+  version = "2.11.0";
 
   src = fetchFromGitHub {
     owner = "silverbulletmd";
     repo = "silverbullet";
     rev = finalAttrs.version;
-    hash = "sha256-tcn0NrABLnX22OWJ3PzYJ5xbTLyNH5p6JtJ6CujkpQQ=";
+    hash = "sha256-aEqmvxtWzvXM8Cv8YrHK9o0G2jlbeqqahAveKr6M+Ps=";
   };
 
-  cargoHash = "sha256-M/bX9oj76kmXGkCzvBJZMeI7/4UJ+yvz84KrysyPOLA=";
+  cargoHash = "sha256-t2RDrdZsCMReDGUUu3r59OAosZNY3TMlvjo/uM2xL8g=";
 
   cargoBuildFlags = [
     "-p"
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pname = "silverbullet-frontend";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-We3K4jZGcC5Q1WBgEOKDKhn8M83srNLP3C36WCOX5Qs=";
+    npmDepsHash = "sha256-EseKAqUJbpIAfJhG1hNlvLgMie/jsXbbVqwea8bEuJQ=";
 
     patches = [
       (replaceVars ./override-version.patch { inherit (finalAttrs) version; })
