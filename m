From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocron: 0.9.14 -> 0.11.0
Date: Sat, 05 Sep 2026 23:03:51 +0000
Message-ID: <560349.patch.bb27c8f09f77@nixpkgs.nixlore.dev>
In-Reply-To: <560349@nixpkgs.nixlore.dev>
References: <560349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560349/commits/bb27c8f09f773048b990e4ca4acc6d70ba279f4d
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gocron.nix             |  4 ++--
 pkgs/by-name/go/gocron/package.nix | 32 ++++++++++--------------------
 2 files changed, 12 insertions(+), 24 deletions(-)

diff --git a/nixos/tests/gocron.nix b/nixos/tests/gocron.nix
index 2625dc474b53..67ba07456494 100644
--- a/nixos/tests/gocron.nix
+++ b/nixos/tests/gocron.nix
@@ -34,10 +34,10 @@
       return status == 0 and int(output) == 1
 
     def start_job():
-      machine.succeed("curl -X POST http://localhost:8156/api/jobs/Test%20job")
+      machine.succeed("curl -X POST http://localhost:8156/api/jobs/test-job")
 
     def job_ran_successfully() -> bool:
-      output = machine.succeed("curl http://localhost:8156/api/runs/Test%20job | jq '.[0].status_id, .[0].logs.[2].message'")
+      output = machine.succeed("curl http://localhost:8156/api/runs/test-job | jq '.[0].status_id, .[0].logs.[2].message'")
       split_output = output.split('\n')
       ran_successfully = int(split_output[0]) == 3
       log_message_as_expected = "Job runs not successfully" in split_output[1]
diff --git a/pkgs/by-name/go/gocron/package.nix b/pkgs/by-name/go/gocron/package.nix
index bc9ea1e8dd31..e2b005e452f7 100644
--- a/pkgs/by-name/go/gocron/package.nix
+++ b/pkgs/by-name/go/gocron/package.nix
@@ -2,12 +2,8 @@
   lib,
   fetchFromGitHub,
   nodejs,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnBuildHook,
-  yarnInstallHook,
-  stdenv,
-  buildGoModule,
+  buildNpmPackage,
+  buildGo127Module,
   makeWrapper,
   bash,
   versionCheckHook,
@@ -15,38 +11,30 @@
   nixosTests,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
 
   pname = "gocron";
-  version = "0.9.14";
+  version = "0.11.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "flohoss";
     repo = "gocron";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LKjK5V+WrzTJlWPytafy8Ypva41RW4/12aSGaJj572I=";
+    hash = "sha256-NyL//yrKqYiwwQBdJHwQcPvjKssX4o9XrymI/6Hvbhc=";
   };
 
-  gocron-web = stdenv.mkDerivation (finalAttrsWebassets: {
+  gocron-web = buildNpmPackage (finalAttrsWebassets: {
     pname = "${finalAttrs.pname}-web";
     src = "${finalAttrs.src}/web";
     inherit (finalAttrs) version;
 
-    yarnOfflineCache = fetchYarnDeps {
-      yarnLock = finalAttrsWebassets.src + "/yarn.lock";
-      hash = "sha256-f0xnF9gd3c0KPrORPVkApyWPy+DazyzHeQu32wWybiw=";
-    };
+    npmDepsHash = "sha256-LVazZ0O82sQGxqyu0Dh4G/SmM33ftLoGqpgKrHMFGks=";
 
-    nativeBuildInputs = [
-      yarnConfigHook
-      yarnBuildHook
-      yarnInstallHook
-      nodejs
-    ];
+    dontNpmInstall = true;
 
     preBuild = ''
-      yarn types
+      npm run types
     '';
 
     postBuild = ''
@@ -55,7 +43,7 @@ buildGoModule (finalAttrs: {
 
   });
 
-  vendorHash = "sha256-VbmS9Fh0pr/dUB+pZBqKbi4bu6Do/3TRr9uI3TmGsOM=";
+  vendorHash = "sha256-p45E84MWNTa0VvvGiOfOZ/ZEJ41m0Wu7g1nTEFYkU6c=";
 
   postPatch = ''
     substituteInPlace handlers/web.go \
