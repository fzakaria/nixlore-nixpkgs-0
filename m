From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devenv: upgrade nix version for 1.8.2
Date: Tue, 26 Aug 2025 16:48:18 +0000
Message-ID: <437179.patch.3bb594ad6293@nixpkgs.nixlore.dev>
In-Reply-To: <437179@nixpkgs.nixlore.dev>
References: <437179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437179/commits/3bb594ad6293349442a60426768b735d9d1fd83a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 01d8accd9ad67d83fb392442de6aa58af3adf900)
---
 pkgs/by-name/de/devenv/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index b50a71452fe2..5304121eaa18 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -15,22 +15,24 @@
 }:
 
 let
+  version = "1.8.2";
+  devenvNixVersion = "2.30.4";
+
   devenv_nix =
     (nixVersions.git.overrideSource (fetchFromGitHub {
       owner = "cachix";
       repo = "nix";
-      rev = "031c3cf42d2e9391eee373507d8c12e0f9606779";
-      hash = "sha256-dOi/M6yNeuJlj88exI+7k154z+hAhFcuB8tZktiW7rg=";
+      rev = "devenv-${devenvNixVersion}";
+      hash = "sha256-3+GHIYGg4U9XKUN4rg473frIVNn8YD06bjwxKS1IPrU=";
     })).overrideAttrs
       (old: {
-        version = "2.30-devenv";
+        pname = "devenv-nix";
+        version = devenvNixVersion;
         doCheck = false;
         doInstallCheck = false;
         # do override src, but the Nix way so the warning is unaware of it
         __intentionallyOverridingVersion = true;
       });
-
-  version = "1.8.2";
 in
 rustPlatform.buildRustPackage {
   pname = "devenv";
