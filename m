From: "squat" <lserven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash-preexec: 0.6.0 -> 0.7.0
Date: Sun, 13 Sep 2026 15:23:20 +0000
Message-ID: <562915.patch.f7a2b117a13d@nixpkgs.nixlore.dev>
In-Reply-To: <562915@nixpkgs.nixlore.dev>
References: <562915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562915/commits/f7a2b117a13d7dd5434fe44300cb55dbc945c01f
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump bash-preexec to the latest version in order to:
1. keep nixpkgs up to date; and more selfishly
2. resolve https://github.com/nix-community/home-manager/issues/5958.

The fix for the above listed issue is included in bash-preexec 0.7.0.
Note that in order to sucessfully build, we need to patch a newly added
test, otherwise the `testPhase` fails.

Signed-off-by: squat <lserven@gmail.com>
---
 pkgs/by-name/ba/bash-preexec/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bash-preexec/package.nix b/pkgs/by-name/ba/bash-preexec/package.nix
index 6ca0b8f337bc..57db5ef7afa0 100644
--- a/pkgs/by-name/ba/bash-preexec/package.nix
+++ b/pkgs/by-name/ba/bash-preexec/package.nix
@@ -3,10 +3,11 @@
   lib,
   fetchFromGitHub,
   bats,
+  git,
 }:
 
 let
-  version = "0.6.0";
+  version = "0.7.0";
 in
 stdenvNoCC.mkDerivation {
   pname = "bash-preexec";
@@ -16,10 +17,13 @@ stdenvNoCC.mkDerivation {
     owner = "rcaloras";
     repo = "bash-preexec";
     tag = version;
-    hash = "sha256-4DzbeIiUX7iXy2CeSvRC2X+XnjVk+/UiMbM/dLHx7zU=";
+    hash = "sha256-/3cZkVQQAcsl3bA7WfvxDxw13NwBr5iylUNybENjV80=";
   };
 
-  nativeCheckInputs = [ bats ];
+  nativeCheckInputs = [
+    bats
+    git
+  ];
 
   dontConfigure = true;
   doCheck = true;
@@ -35,6 +39,10 @@ stdenvNoCC.mkDerivation {
     # See https://github.com/rcaloras/bash-preexec/issues/121
     sed -i '/^@test.*IFS/,/^}/d' test/bash-preexec.bats
 
+    # release-script.bats executes script/release directly; its
+    # `#!/usr/bin/env bash` shebang fails in the sandbox (no /usr/bin/env).
+    patchShebangs script/release
+
     runHook postPatch
   '';
 
