From: "Dylan M. Taylor" <dylan@dylanmtaylor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headlamp: 0.43.0 -> 0.44.0
Date: Thu, 30 Jul 2026 20:51:31 +0000
Message-ID: <547527.patch.ecd1ff9d0b69@nixpkgs.nixlore.dev>
In-Reply-To: <547527@nixpkgs.nixlore.dev>
References: <547527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547527/commits/ecd1ff9d0b69eacb424f0fc8545adef4bc1a257a
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Kiro CLI (GPT 5.6 Sol)
---
 pkgs/by-name/he/headlamp-frontend/package.nix |  2 +-
 pkgs/by-name/he/headlamp-server/package.nix   | 10 +++++++---
 pkgs/by-name/he/headlamp/package.nix          |  3 ++-
 3 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/headlamp-frontend/package.nix b/pkgs/by-name/he/headlamp-frontend/package.nix
index 10866da81cbb..ca9d4382e2bb 100644
--- a/pkgs/by-name/he/headlamp-frontend/package.nix
+++ b/pkgs/by-name/he/headlamp-frontend/package.nix
@@ -12,7 +12,7 @@ buildNpmPackage {
 
   sourceRoot = "${headlamp-server.src.name}/frontend";
 
-  npmDepsHash = "sha256-v8aMlOk2JD2DzcUMWTK+2QP44n1Nl0LQPcIry7W51vg=";
+  npmDepsHash = "sha256-VcwKNpHjQlpeDxqhDxNZnTt0BaUPHWZUivU4kqSi6yw=";
 
   postPatch = ''
     chmod -R u+w ../app
diff --git a/pkgs/by-name/he/headlamp-server/package.nix b/pkgs/by-name/he/headlamp-server/package.nix
index 5abca97e1995..8d9bfce1c89e 100644
--- a/pkgs/by-name/he/headlamp-server/package.nix
+++ b/pkgs/by-name/he/headlamp-server/package.nix
@@ -3,12 +3,13 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update,
+  npm-lockfile-fix,
   writeShellScript,
 }:
 
 buildGoModule rec {
   pname = "headlamp-server";
-  version = "0.43.0";
+  version = "0.44.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,12 +18,15 @@ buildGoModule rec {
     owner = "kubernetes-sigs";
     repo = "headlamp";
     tag = "v${version}";
-    hash = "sha256-6TGKBKR0WR4Xv7lGCgMFVG/nc19oMOP5cJcgT0bw6Ag=";
+    hash = "sha256-khDx0/5PEmbfS5iGicVH182ZxysapQG0rqbmp9rBxIk=";
+    postFetch = ''
+      ${lib.getExe npm-lockfile-fix} $out/app/package-lock.json
+    '';
   };
 
   modRoot = "backend";
 
-  vendorHash = "sha256-U0H1Dj38ajRGFqcWszveWckxenaKa4nrPg81GyIpS0U=";
+  vendorHash = "sha256-5nh4IxYr3wdXA8WLlK8LVCm4DqHFB4r+fA+Ix0e5EAc=";
 
   # Don't embed frontend - Electron serves it directly. This also prevents
   # the server from auto-opening a browser window.
diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
index 6a5fef440f67..640eac4e73be 100644
--- a/pkgs/by-name/he/headlamp/package.nix
+++ b/pkgs/by-name/he/headlamp/package.nix
@@ -17,7 +17,8 @@ buildNpmPackage {
 
   sourceRoot = "${headlamp-server.src.name}/app";
 
-  npmDepsHash = "sha256-gZr+ni3dmrjqHDwoFxgGM0/Kf3R1Qy2SZetLtGtDY+0=";
+  npmDepsHash = "sha256-D9H3aQ54dWGaZJVknfbTjBxhfJ7UbfHvOzrAx8k62W8=";
+  npmDepsFetcherVersion = 2;
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
