From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] witr: 0.3.0 -> 0.3.1
Date: Thu, 19 Mar 2026 05:08:15 +0000
Message-ID: <501221.patch.8ff3e5448303@nixpkgs.nixlore.dev>
In-Reply-To: <501221@nixpkgs.nixlore.dev>
References: <501221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501221/commits/8ff3e54483033221112d16dda745554b47f3520d
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/witr/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wi/witr/package.nix b/pkgs/by-name/wi/witr/package.nix
index 06945f4eb9cc..79c5e0095627 100644
--- a/pkgs/by-name/wi/witr/package.nix
+++ b/pkgs/by-name/wi/witr/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "witr";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "pranshuparmar";
     repo = "witr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HMaFus6sT2+lUauXsADKnCSeQZFEWNUmfRfgYkT3CJY=";
+    hash = "sha256-kjWhSRPU4OwRi4Azs7Ql//aMOhHU9Aya2EDcpNwOr6E=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -27,12 +27,12 @@ buildGoModule (finalAttrs: {
   vendorHash = null;
 
   ldflags = [
-    "-X main.version=v${finalAttrs.version}"
+    "-X github.com/pranshuparmar/witr/internal/version.Version=v${finalAttrs.version}"
   ];
 
   preBuild = ''
-    ldflags+=" -X=main.commit=$(cat COMMIT)"
-    ldflags+=" -X=main.buildDate=$(cat SOURCE_DATE_EPOCH)"
+    ldflags+=" -X=github.com/pranshuparmar/witr/internal/version.Commit=$(cat COMMIT)"
+    ldflags+=" -X=github.com/pranshuparmar/witr/internal/version.BuildDate=$(cat SOURCE_DATE_EPOCH)"
   '';
 
   nativeBuildInputs = [ installShellFiles ];
