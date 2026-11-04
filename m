From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsshub: 2026.10.22-8467.7aaf947 -> 2026.11.03-8565.53c4e54
Date: Wed, 04 Nov 2026 05:04:02 +0000
Message-ID: <582992.patch.742aad21fa2e@nixpkgs.nixlore.dev>
In-Reply-To: <582992@nixpkgs.nixlore.dev>
References: <582992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582992/commits/742aad21fa2e0427816952b546b23f5afb82070e
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to pnpm 12 and fetcherVersion 5 to support the upstream lockfile
format and fix automatic dependency hash updates. Refresh the git hash
patch for upstream changes.

Fix: https://nixpkgs-update-logs.nixos.org/rsshub/2026-11-04.log
Diff: https://github.com/DIYgod/RSSHub/compare/v2026.10.22-8467.7aaf947...v2026.11.03-8565.53c4e54
Changelog: https://github.com/DIYgod/RSSHub/releases/tag/v2026.11.03-8565.53c4e54

Built with sandboxing on aarch64-darwin. Verified /healthz and the homepage.

Assisted-by: Zed (Gemini 4 Argon · Copilot)
---
 .../by-name/rs/rsshub/0001-fix-git-hash.patch | 21 ++++++++++++-------
 pkgs/by-name/rs/rsshub/package.nix            | 14 ++++++-------
 2 files changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/rs/rsshub/0001-fix-git-hash.patch b/pkgs/by-name/rs/rsshub/0001-fix-git-hash.patch
index 3cfa677a428b..e5d8d6fab91d 100644
--- a/pkgs/by-name/rs/rsshub/0001-fix-git-hash.patch
+++ b/pkgs/by-name/rs/rsshub/0001-fix-git-hash.patch
@@ -4,22 +4,27 @@ Date: Tue, 9 Jul 2024 16:49:41 +0800
 Subject: [PATCH] fix git hash
 
 ---
- lib/utils/git-hash.ts | 12 ++----------
- 1 file changed, 2 insertions(+), 10 deletions(-)
+ lib/utils/git-hash.ts | 20 ++------------------
+ 1 file changed, 2 insertions(+), 18 deletions(-)
 
 diff --git a/lib/utils/git-hash.ts b/lib/utils/git-hash.ts
-index 458651a..795bb88 100644
 --- a/lib/utils/git-hash.ts
 +++ b/lib/utils/git-hash.ts
-@@ -1,14 +1,6 @@
- import { execSync } from 'node:child_process';
- 
+@@ -1,20 +1,4 @@
+-import { execSync } from 'node:child_process';
+-
+-// without git, or outside a repository (as installed from npm), git's complaint is left unprinted
+-const git = (command: string) =>
+-    execSync(command, { stdio: ['ignore', 'pipe', 'ignore'] })
+-        .toString()
+-        .trim();
+-
 -let gitHash = process.env.HEROKU_SLUG_COMMIT?.slice(0, 8) || process.env.VERCEL_GIT_COMMIT_SHA?.slice(0, 8);
 -let gitDate: Date | undefined;
 -if (!gitHash) {
 -    try {
--        gitHash = execSync('git rev-parse HEAD').toString().trim().slice(0, 8);
--        gitDate = new Date(execSync('git log -1 --format=%cd').toString().trim());
+-        gitHash = git('git rev-parse HEAD').slice(0, 8);
+-        gitDate = new Date(git('git log -1 --format=%cd'));
 -    } catch {
 -        gitHash = 'unknown';
 -    }
diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
index 8870df9cc7a9..9337d5199c10 100644
--- a/pkgs/by-name/rs/rsshub/package.nix
+++ b/pkgs/by-name/rs/rsshub/package.nix
@@ -4,7 +4,7 @@
   makeBinaryWrapper,
   nix-update-script,
   nodejs,
-  pnpm_10,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   replaceVars,
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsshub";
-  version = "2026.10.22-8467.7aaf947";
+  version = "2026.11.03-8565.53c4e54";
 
   src = fetchFromGitHub {
     owner = "DIYgod";
     repo = "RSSHub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N7eYVu2CMFLrM862QsRU3DxczG+sFgCdAYi55uLLt4k=";
+    hash = "sha256-1TUmbdmVMEZ9C9vmd5I4GiGg1RqtjDUwODxhQT27Gc0=";
   };
 
   patches = [
@@ -29,16 +29,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    fetcherVersion = 3;
-    hash = "sha256-D0m3kGgnSrL0KZ8dBNM2Ab7Kh8GqrIam1W/ImAUaMi4=";
-    pnpm = pnpm_10;
+    fetcherVersion = 5;
+    hash = "sha256-uypVk5hiymS6ZBchGo9r1XceADIqSHuBnyMIGHz7vnw=";
+    pnpm = pnpm_12;
   };
 
   nativeBuildInputs = [
     makeBinaryWrapper
     nodejs
     pnpmConfigHook
-    pnpm_10
+    pnpm_12
   ];
 
   buildPhase = ''
