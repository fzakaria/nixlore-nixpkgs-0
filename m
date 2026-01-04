From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] witr: 0.1.1 -> 0.1.8
Date: Sun, 04 Jan 2026 11:33:30 +0000
Message-ID: <476828.patch.bfcf56e75294@nixpkgs.nixlore.dev>
In-Reply-To: <476828@nixpkgs.nixlore.dev>
References: <476828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476828/commits/bfcf56e75294a88b7249de935b646a7c0abe2087
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/witr/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/witr/package.nix b/pkgs/by-name/wi/witr/package.nix
index f1cc59446a06..48e2bc9bd00c 100644
--- a/pkgs/by-name/wi/witr/package.nix
+++ b/pkgs/by-name/wi/witr/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "witr";
-  version = "0.1.1";
+  version = "0.1.8";
 
   src = fetchFromGitHub {
     owner = "pranshuparmar";
     repo = "witr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U93fdcJ6Xdo2Z9WMVCFR2wxo1dhXVFd5MWGTF8B9a3M=";
+    hash = "sha256-GRgbqZ3G/cpCzsm4/T7IB/XoT1K7Gqique908W31lhg=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -37,8 +37,12 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  subPackages = [
+    "cmd/witr"
+  ];
+
   postInstall = ''
-    installManPage docs/witr.1
+    installManPage docs/cli/witr.1
   '';
 
   meta = {
