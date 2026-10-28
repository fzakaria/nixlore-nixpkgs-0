From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dopamine: move patches out of src
Date: Wed, 28 Oct 2026 19:22:11 +0000
Message-ID: <580202.patch.44c673ade917@nixpkgs.nixlore.dev>
In-Reply-To: <580202@nixpkgs.nixlore.dev>
References: <580202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580202/commits/44c673ade91713a02c737df46924b56fa3dd121e
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dopamine/package.nix | 35 +++++++++++++---------------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/do/dopamine/package.nix b/pkgs/by-name/do/dopamine/package.nix
index 1f1a8bbe5aa5..000924591a0f 100644
--- a/pkgs/by-name/do/dopamine/package.nix
+++ b/pkgs/by-name/do/dopamine/package.nix
@@ -6,32 +6,29 @@
   electron,
   python3,
   xcodebuild,
-  applyPatches,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "dopamine";
   version = "3.0.9";
 
-  # needed to upgrade better-sqlite3 in npmConfigHook
-  src = applyPatches {
-    src = fetchFromGitHub {
-      owner = "digimezzo";
-      repo = "dopamine";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-2I/xGuBFGtSCKWaM5J574tk1c1yxgCo1fnJr/uGPq2c=";
-    };
-    patches = [
-      # register-scheme contains install scripts, but has no lockfile
-      ./remove-register-scheme.patch
-
-      # fixes node-addon-api errors with aarch64-darwin
-      ./update-node-addon-api.patch
-
-      # bump better-sqlite3 to work with electron 41
-      ./bump-better-sqlite3.patch
-    ];
+  src = fetchFromGitHub {
+    owner = "digimezzo";
+    repo = "dopamine";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2I/xGuBFGtSCKWaM5J574tk1c1yxgCo1fnJr/uGPq2c=";
   };
 
+  patches = [
+    # register-scheme contains install scripts, but has no lockfile
+    ./remove-register-scheme.patch
+
+    # fixes node-addon-api errors with aarch64-darwin
+    ./update-node-addon-api.patch
+
+    # bump better-sqlite3 to work with electron 41
+    ./bump-better-sqlite3.patch
+  ];
+
   npmDepsHash = "sha256-LaHqS36bMN/kkb6+3GpmTOTAEaEMH3yy04jM3OfR+1k=";
 
   nativeBuildInputs = [
