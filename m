From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readeck: pin nodejs version to nodejs_22
Date: Thu, 01 Jan 2026 15:36:06 +0000
Message-ID: <475924.patch.44cc2741ab1c@nixpkgs.nixlore.dev>
In-Reply-To: <475924@nixpkgs.nixlore.dev>
References: <475924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475924/commits/44cc2741ab1cee07535b36c5081da170cd47a643
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readeck/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/readeck/package.nix b/pkgs/by-name/re/readeck/package.nix
index e9f3ccc42b78..92fe8d79ac89 100644
--- a/pkgs/by-name/re/readeck/package.nix
+++ b/pkgs/by-name/re/readeck/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitea,
   fetchNpmDeps,
   buildGoModule,
-  nodejs,
+  nodejs_22,
   npmHooks,
   python3,
 }:
@@ -20,12 +20,8 @@ buildGoModule rec {
     hash = "sha256-9M9Bgl1CJ35x/Onlk5xUNCFkZKW40efF6qMOM+2/HR0=";
   };
 
-  postPatch = ''
-    sed -i -e '/^go /s/1.25.5/1.25.4/' go.mod
-  '';
-
   nativeBuildInputs = [
-    nodejs
+    nodejs_22
     npmHooks.npmConfigHook
     (python3.withPackages (ps: with ps; [ babel ]))
   ];
