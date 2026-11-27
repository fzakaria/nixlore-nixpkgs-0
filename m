From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] faust2: add update script
Date: Fri, 27 Nov 2026 19:57:23 +0000
Message-ID: <594326.patch.f3af6b3e8e77@nixpkgs.nixlore.dev>
In-Reply-To: <594326@nixpkgs.nixlore.dev>
References: <594326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594326/commits/f3af6b3e8e77b83c1be5f47811a47cade72c88b9
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using version-regex from borgbackup because otherwise it gets the
llvm-23.1.3-1 static LLVM library release.
---
 pkgs/by-name/fa/faust2/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix
index 21fb57d5ec7a..36c04273cd5a 100644
--- a/pkgs/by-name/fa/faust2/package.nix
+++ b/pkgs/by-name/fa/faust2/package.nix
@@ -19,6 +19,7 @@
   which,
   ncurses,
   fetchpatch,
+  nix-update-script,
 }:
 
 let
@@ -75,7 +76,16 @@ let
         libxml2
       ];
 
-      passthru = { inherit wrap wrapWithBuildEnv faust2ApplBase; };
+      passthru = {
+        inherit wrap wrapWithBuildEnv faust2ApplBase;
+        updateScript = nix-update-script {
+          # Only match tags formatted as x.y.z (e.g., 1.2.3)
+          extraArgs = [
+            "--version-regex"
+            "^([0-9]+\\.[0-9]+\\.[0-9]+)$"
+          ];
+        };
+      };
 
       preConfigure = ''
         # include llvm-config in path
