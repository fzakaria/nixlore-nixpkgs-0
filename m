From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pack: 0.37.0 -> 0.38.2
Date: Mon, 21 Jul 2025 16:45:33 +0000
Message-ID: <427193.patch.3870c96afa37@nixpkgs.nixlore.dev>
In-Reply-To: <427193@nixpkgs.nixlore.dev>
References: <427193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427193/commits/3870c96afa37077ae9c50e8c49cce56e3c3e91bf
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pack/package.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pa/pack/package.nix b/pkgs/by-name/pa/pack/package.nix
index 8aba6bdefce1..1ac1d813cbf5 100644
--- a/pkgs/by-name/pa/pack/package.nix
+++ b/pkgs/by-name/pa/pack/package.nix
@@ -3,36 +3,43 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
-  testers,
-  pack,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "pack";
-  version = "0.37.0";
+  version = "0.38.2";
 
   src = fetchFromGitHub {
     owner = "buildpacks";
     repo = "pack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QCN0UvWa5u9XX5LvY3yD8Xz2s1XzZUg/WXnAfWwZnY0=";
+    hash = "sha256-JDvNG0HMwr/bbWbuSLwuC5y+ZePECW4u+dzMBcKrcNk=";
   };
 
-  vendorHash = "sha256-W8FTk2eJYaTE9gCRwrT+mDhda/ZZeCytqQ9vvVZZHSQ=";
+  subPackages = [ "." ];
 
-  subPackages = [ "cmd/pack" ];
+  vendorHash = "sha256-PvGoHJP+MsfidKz72qFx638x+uirhgckIKCBdTUrqB8=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/buildpacks/pack.Version=${finalAttrs.version}"
+    "-X github.com/buildpacks/pack/pkg/client.Version=${finalAttrs.version}"
   ];
 
   passthru = {
     updateScript = nix-update-script { };
-    tests.version = testers.testVersion { package = pack; };
   };
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckProgramArg = "--version";
+  versionCheckKeepEnvironment = [ "HOME" ];
+
   meta = {
     description = "CLI for building apps using Cloud Native Buildpacks";
     homepage = "https://github.com/buildpacks/pack/";
