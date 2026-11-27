From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsshub: 2026.11.15-8657.a747f0e -> 2026.11.27-8770.gea99cee
Date: Fri, 27 Nov 2026 14:33:13 +0000
Message-ID: <594196.patch.5f8fff3c7b93@nixpkgs.nixlore.dev>
In-Reply-To: <594196@nixpkgs.nixlore.dev>
References: <594196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594196/commits/5f8fff3c7b939ce6e459e3fa2a964fda75f82561
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsshub/0001-fix-git-hash.patch |  6 +++---
 pkgs/by-name/rs/rsshub/package.nix             | 15 ++++++++-------
 2 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/rs/rsshub/0001-fix-git-hash.patch b/pkgs/by-name/rs/rsshub/0001-fix-git-hash.patch
index e5d8d6fab91d..00b1a93910f1 100644
--- a/pkgs/by-name/rs/rsshub/0001-fix-git-hash.patch
+++ b/pkgs/by-name/rs/rsshub/0001-fix-git-hash.patch
@@ -20,16 +20,16 @@ diff --git a/lib/utils/git-hash.ts b/lib/utils/git-hash.ts
 -        .trim();
 -
 -let gitHash = process.env.HEROKU_SLUG_COMMIT?.slice(0, 8) || process.env.VERCEL_GIT_COMMIT_SHA?.slice(0, 8);
--let gitDate: Date | undefined;
+-let gitDate: Temporal.Instant | undefined;
 -if (!gitHash) {
 -    try {
 -        gitHash = git('git rev-parse HEAD').slice(0, 8);
--        gitDate = new Date(git('git log -1 --format=%cd'));
+-        gitDate = Temporal.Instant.from(git('git log -1 --format=%cI'));
 -    } catch {
 -        gitHash = 'unknown';
 -    }
 -}
 +let gitHash = '@GIT_HASH@'.slice(0, 8);
-+let gitDate = new Date('Thu Jan 1 00:00:00 1970 +0000');
++let gitDate = Temporal.Instant.fromEpochMilliseconds(0);
  
  export { gitDate, gitHash };
diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
index 5633273e093d..fc1b30395aed 100644
--- a/pkgs/by-name/rs/rsshub/package.nix
+++ b/pkgs/by-name/rs/rsshub/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   makeBinaryWrapper,
   nix-update-script,
-  nodejs,
+  nodejs_26,
   pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
@@ -12,31 +12,32 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsshub";
-  version = "2026.11.15-8657.a747f0e";
+  version = "2026.11.27-8770.gea99cee";
 
   src = fetchFromGitHub {
     owner = "DIYgod";
     repo = "RSSHub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XG4E3oWN/vD2rWamKLdk3gzUhGUB3qI/tZBbREl3UJg=";
+    hash = "sha256-MP9qm1XtYaZ1ecC7QvGWLhbp/JHtCSfEKrgSfW+7vQI=";
   };
 
   patches = [
     (replaceVars ./0001-fix-git-hash.patch {
-      GIT_HASH = lib.last (lib.splitString "." finalAttrs.version);
+      # Follow upstream tag format: v$(date -u +%Y.%-m.%-d)-${GITHUB_RUN_NUMBER}.g${GITHUB_SHA:0:7}
+      GIT_HASH = lib.last (lib.splitString ".g" finalAttrs.version);
     })
   ];
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 5;
-    hash = "sha256-QunJ0EG6/RRBN7bmmyf8fUomWWOxhY2jD3U5wtKjJYA=";
+    hash = "sha256-2o6hP9il5q8ngjP+W6r1ES59Xo3W2P1HIcXbt6uGhuU=";
     pnpm = pnpm_12;
   };
 
   nativeBuildInputs = [
     makeBinaryWrapper
-    nodejs
+    nodejs_26
     pnpmConfigHook
     pnpm_12
   ];
@@ -63,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   preFixup = ''
-    makeWrapper ${lib.getExe nodejs} $out/bin/rsshub \
+    makeWrapper ${lib.getExe nodejs_26} $out/bin/rsshub \
       --set "NODE_ENV" "production" \
       --set "NO_LOGFILES" "true" \
       --add-flags "$out/lib/rsshub/dist/index.mjs"
