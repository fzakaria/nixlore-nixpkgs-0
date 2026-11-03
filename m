From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openasar: fix (patch) for readonly modules dir
Date: Tue, 03 Nov 2026 17:06:42 +0000
Message-ID: <582751.patch.da85bfbda0cf@nixpkgs.nixlore.dev>
In-Reply-To: <582751@nixpkgs.nixlore.dev>
References: <582751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582751/commits/da85bfbda0cfabcf3a2da6058d9537fb3ca2005c
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream: https://github.com/GooseMod/OpenAsar/pull/262
---
 pkgs/by-name/op/openasar/package.nix          |  4 +++
 .../op/openasar/readonly-modules-dir.patch    | 25 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/op/openasar/readonly-modules-dir.patch

diff --git a/pkgs/by-name/op/openasar/package.nix b/pkgs/by-name/op/openasar/package.nix
index 71fab60c5546..8ea0346e071c 100644
--- a/pkgs/by-name/op/openasar/package.nix
+++ b/pkgs/by-name/op/openasar/package.nix
@@ -23,6 +23,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-aKyhFsecE1nRYYQVSYPUm5MY69dfEv2MnmiyVxfrwhk=";
   };
 
+  patches = [
+    # Remove when upstream fix gets merged: https://github.com/GooseMod/OpenAsar/pull/262
+    ./readonly-modules-dir.patch
+  ];
   postPatch = ''
     # Hardcode unzip path
     substituteInPlace ./src/updater/moduleUpdater.js \
diff --git a/pkgs/by-name/op/openasar/readonly-modules-dir.patch b/pkgs/by-name/op/openasar/readonly-modules-dir.patch
new file mode 100644
index 000000000000..59e9257ec956
--- /dev/null
+++ b/pkgs/by-name/op/openasar/readonly-modules-dir.patch
@@ -0,0 +1,25 @@
+Author: Willy <jemand771@gmx.net>
+Date:   Tue Nov 3 17:21:00 2026 +0100
+
+    don't attempt to purge `modules/pending` if the module updater is disabled anyway
+    
+    if `checkModules()` is never run, there's no point in precreating the dir.
+    fixes installation on readonly filesystems (bwrap from nixpkgs, flatpak, ...)
+
+diff --git a/src/updater/moduleUpdater.js b/src/updater/moduleUpdater.js
+index a59da05..564b911 100644
+--- a/src/updater/moduleUpdater.js
++++ b/src/updater/moduleUpdater.js
+@@ -61,8 +61,10 @@ exports.init = (endpoint, { releaseChannel, version }) => {
+   Module.globalPaths.push(basePath);
+ 
+   // Purge pending
+-  fs.rmSync(downloadPath, { recursive: true, force: true });
+-  mkdir(downloadPath);
++  if (!skipModule) {
++    fs.rmSync(downloadPath, { recursive: true, force: true });
++    mkdir(downloadPath);
++  }
+ 
+   try {
+     installed = JSON.parse(fs.readFileSync(manifestPath));
