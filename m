From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudatoolkit: set pname instead of name
Date: Tue, 03 Feb 2026 21:21:32 +0000
Message-ID: <486686.patch.f21b68b3cb84@nixpkgs.nixlore.dev>
In-Reply-To: <486686@nixpkgs.nixlore.dev>
References: <486686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486686/commits/f21b68b3cb843f160b2083dfa5dc35b7fedd18bf
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/cudatoolkit.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudatoolkit.nix b/pkgs/development/cuda-modules/packages/cudatoolkit.nix
index 3309b31d01b0..6eadaf032c6a 100644
--- a/pkgs/development/cuda-modules/packages/cudatoolkit.nix
+++ b/pkgs/development/cuda-modules/packages/cudatoolkit.nix
@@ -64,7 +64,7 @@ let
   allPackages = (map (p: p.__spliced.buildHost or p) hostPackages) ++ targetPackages;
 in
 symlinkJoin rec {
-  name = "cuda-merged-${cudaMajorMinorVersion}";
+  pname = "cuda-merged";
   version = cudaMajorMinorVersion;
 
   paths = builtins.concatMap getAllOutputs allPackages;
@@ -72,7 +72,7 @@ symlinkJoin rec {
   passthru = {
     cc = lib.warn "cudaPackages.cudatoolkit is deprecated, refer to the manual and use splayed packages instead" backendStdenv.cc;
     lib = symlinkJoin {
-      inherit name;
+      inherit pname version;
       paths = map (p: lib.getLib p) allPackages;
     };
   };
