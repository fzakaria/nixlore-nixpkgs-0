From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cue: no version injection
Date: Thu, 05 Mar 2026 06:51:59 +0000
Message-ID: <496799.patch.a70d42d74cce@nixpkgs.nixlore.dev>
In-Reply-To: <496799@nixpkgs.nixlore.dev>
References: <496799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496799/commits/a70d42d74ccedbfe7cea64666884b15eef572ac8
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cue/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cu/cue/package.nix b/pkgs/by-name/cu/cue/package.nix
index a45ceebe8179..4365b72b541f 100644
--- a/pkgs/by-name/cu/cue/package.nix
+++ b/pkgs/by-name/cu/cue/package.nix
@@ -6,6 +6,7 @@
   installShellFiles,
   testers,
   callPackage,
+  git,
 }:
 
 buildGoModule (finalAttrs: {
@@ -16,19 +17,29 @@ buildGoModule (finalAttrs: {
     owner = "cue-lang";
     repo = "cue";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dmoBux8yeyXa2bNL/qpQ0UDdXlAV8/aT1Xc4xnH0EFQ=";
+    hash = "sha256-rBs2jd3lIzPV/f+xKs0SKxDBHPt0BypPvTU/ZXUc1S8=";
+    leaveDotGit = true;
   };
 
   vendorHash = "sha256-KPhwu4Z8PcXr74NEZ9+Uz7FHIMzcKqkd20FDFW+a2NA=";
 
   subPackages = [ "cmd/*" ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    git
+  ];
+
+  preBuild = ''
+    # fetchgit with leaveDotGit sanitizes .git/index; restore it so Go does not see a dirty tree.
+    git reset --hard HEAD
+    echo "/vendor/" >> .git/info/exclude
+    git tag -f v${finalAttrs.version}
+  '';
 
   ldflags = [
     "-s"
     "-w"
-    "-X cuelang.org/go/cmd/cue/cmd.version=v${finalAttrs.version}"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -45,7 +56,7 @@ buildGoModule (finalAttrs: {
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
         command = "cue version";
-        version = "v${finalAttrs.version}";
+        version = "cue version v${finalAttrs.version}";
       };
     };
   };
