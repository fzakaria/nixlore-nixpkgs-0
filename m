From: "benthecarman" <benthecarman@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightning-terminal: 0.17.0-alpha -> 0.17.2-alpha
Date: Tue, 18 Aug 2026 20:31:13 +0000
Message-ID: <554052.patch.89aec0c0328d@nixpkgs.nixlore.dev>
In-Reply-To: <554052@nixpkgs.nixlore.dev>
References: <554052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554052/commits/89aec0c0328d909548f0b270240437d6b924d374
X-GitHub-Login: benthecarman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning-terminal/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
index 9bd9244214f7..675ebdab0b51 100644
--- a/pkgs/by-name/li/lightning-terminal/package.nix
+++ b/pkgs/by-name/li/lightning-terminal/package.nix
@@ -23,12 +23,12 @@
 
 buildGoModule rec {
   pname = "lightning-terminal";
-  version = "0.17.0-alpha";
+  version = "0.17.2-alpha";
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "lightning-terminal";
     tag = "v${version}";
-    hash = "sha256-TjvQaKT2+n08efm+hRImmyFkvoyl0hfyw3dgtm6S/gk=";
+    hash = "sha256-KS6aIVkeVMUQ3Jmyzix19azmhHc+ymPIfdUBZvoH05A=";
     leaveDotGit = true;
     # Populate values that require us to use git.
     postFetch = ''
@@ -41,7 +41,7 @@ buildGoModule rec {
     '';
   };
 
-  vendorHash = "sha256-VaXYBl6upod1fI86C7SzWD0Er2T81dZzaaBoFWTEoJc=";
+  vendorHash = "sha256-LKdAICI9Q3DY1jgy3p5eR6U3BNeLv0yZ3d8Jd79hDmM=";
 
   buildInputs = [ lightning-app ];
   postUnpack = ''
@@ -171,16 +171,9 @@ buildGoModule rec {
     version = "0.0.1";
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = "${src}/app/yarn.lock";
-      hash = "sha256-EJwrnsIBwLKDI3mF54EjLvaKu1PYKKLXed9SKKwUZNA=";
+      hash = "sha256-qYfbH0d4/b1ct3N8DkQx3tj7/2gJ8wwz1uNhAOP51ug=";
     };
 
-    # Remove this command from package.json. It requires Git and it is not
-    # really needed.
-    postPatch = ''
-      substituteInPlace package.json \
-        --replace '"postbuild": "git restore build/.gitkeep",' ' '
-    '';
-
     nativeBuildInputs = [
       nodejs
       yarn
