From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openobserve: 1.1.2 -> 1.2.0
Date: Sun, 29 Nov 2026 21:28:18 +0000
Message-ID: <595234.patch.6594458d1600@nixpkgs.nixlore.dev>
In-Reply-To: <595234@nixpkgs.nixlore.dev>
References: <595234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595234/commits/6594458d160069b1b75730c34440d8ef49530b92
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openobserve/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
index e4fd6bd733a6..48108cf13e1d 100644
--- a/pkgs/by-name/op/openobserve/package.nix
+++ b/pkgs/by-name/op/openobserve/package.nix
@@ -16,6 +16,7 @@
   zstd,
   versionCheckHook,
   buildNpmPackage,
+  npm-lockfile-fix,
   gitUpdater,
   installShellFiles,
   # Enterprise Edition ships only as a prebuilt binary
@@ -23,7 +24,7 @@
 }:
 
 let
-  version = "1.1.2";
+  version = "1.2.0";
   updateScript = gitUpdater {
     rev-prefix = "v";
     ignoredVersions = "rc";
@@ -48,7 +49,7 @@ if enableEnterprise then
 
     src = fetchurl {
       url = "https://downloads.openobserve.ai/releases/o2-enterprise/v${finalAttrs.version}/openobserve-ee-v${finalAttrs.version}-linux-amd64-musl.tar.gz";
-      hash = "sha256-iorrMRPRRpsVKZ0iOUwdJGLQsA3/ZnOcKgBT2beCqgA=";
+      hash = "sha256-a8udqt8H6slQBag5o6Lx/0QQIBvxpFbd9dGE0XnZIkc=";
     };
 
     # The tarball is a single flat `openobserve` binary.
@@ -100,7 +101,7 @@ else
 
         sourceRoot = "${finalAttrs.src.name}/web";
 
-        npmDepsHash = "sha256-ASI9b7/rXxq2SO6QyxbXLmppiYJtXka7595Y5Y6YygY=";
+        npmDepsHash = "sha256-9ToTuJFQf4i+A3ehS9UuVCnSToe8tN+mgrA69iD0Uro=";
 
         preBuild = ''
           mkdir -p src/assets/ai-datasource-content/generated
@@ -141,7 +142,10 @@ else
         owner = "openobserve";
         repo = "openobserve";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-9GKdLLm/LaOhCyMGs2ocGwr8ib1hf6g1uIGJ7l/pL68=";
+        hash = "sha256-mJRhcrwpnDFE/XDQLB2ETC4095o3e5sqtPl6c0COji8=";
+        postFetch = ''
+          ${lib.getExe npm-lockfile-fix} $out/web/package-lock.json
+        '';
       };
 
       patches = [
@@ -164,7 +168,7 @@ else
         cp -r ${web}/share/openobserve-ui web/dist
       '';
 
-      cargoHash = "sha256-unWuuJv3XaDzgpDYt1CuNOGtxNJwQCxDO3UA6TE9/Zo=";
+      cargoHash = "sha256-vhBGsAsk+FqQE671HyMqDKd/TFgcMNLkG7hIVBSBTNs=";
 
       nativeBuildInputs = [
         pkg-config
