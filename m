From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] libglycin: Remove glycin3PathsPatch
Date: Sun, 18 Jan 2026 17:57:19 +0000
Message-ID: <481377.patch.30bd0581fc11@nixpkgs.nixlore.dev>
In-Reply-To: <481377@nixpkgs.nixlore.dev>
References: <481377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481377/commits/30bd0581fc1197692c72d71866f2258b62692d2e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is now unused as it has been superseded by the setup hook.
---
 pkgs/by-name/li/libglycin/fix-glycin-3-paths.patch | 13 -------------
 pkgs/by-name/li/libglycin/package.nix              |  4 ----
 2 files changed, 17 deletions(-)
 delete mode 100644 pkgs/by-name/li/libglycin/fix-glycin-3-paths.patch

diff --git a/pkgs/by-name/li/libglycin/fix-glycin-3-paths.patch b/pkgs/by-name/li/libglycin/fix-glycin-3-paths.patch
deleted file mode 100644
index 35b22f06fa36..000000000000
--- a/pkgs/by-name/li/libglycin/fix-glycin-3-paths.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/vendor/glycin/src/sandbox.rs b/vendor/glycin/src/sandbox.rs
-index 90cd5f6..17a6469 100644
---- a/vendor/glycin/src/sandbox.rs
-+++ b/vendor/glycin/src/sandbox.rs
-@@ -251,7 +251,7 @@ impl Sandbox {
-     }
- 
-     async fn bwrap_command(&self, seccomp_memfd: &Memfd) -> Result<Command, Error> {
--        let mut command = Command::new("bwrap");
-+        let mut command = Command::new("@bwrap@");
- 
-         command.args([
-             "--unshare-all",
diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index fb58547f0b5c..8429f754c17d 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -128,10 +128,6 @@ stdenv.mkDerivation (finalAttrs: {
         updateLockfile
       ];
 
-    glycin3PathsPatch = replaceVars ./fix-glycin-3-paths.patch {
-      bwrap = "${bubblewrap}/bin/bwrap";
-    };
-
     patchVendorHook =
       makeSetupHook
         {
