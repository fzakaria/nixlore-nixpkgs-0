From: "Tobias Frischmann" <tobias.frischmann@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pangolin-cli: 0.16.0 -> 0.18.0
Date: Sat, 03 Oct 2026 15:31:47 +0000
Message-ID: <569873.patch.e26d6e56e274@nixpkgs.nixlore.dev>
In-Reply-To: <569873@nixpkgs.nixlore.dev>
References: <569873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569873/commits/e26d6e56e274737464de93b129fd346db42a1616
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7ef1b96a69be39b86cf927d55f88f1d7cb65859b)
---
 pkgs/by-name/pa/pangolin-cli/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pangolin-cli/package.nix b/pkgs/by-name/pa/pangolin-cli/package.nix
index c27cdb3be96b..d29aa0d1160b 100644
--- a/pkgs/by-name/pa/pangolin-cli/package.nix
+++ b/pkgs/by-name/pa/pangolin-cli/package.nix
@@ -6,24 +6,27 @@
   installShellFiles,
   versionCheckHook,
   nix-update-script,
+  fosrl-newt,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "pangolin-cli";
-  version = "0.16.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "cli";
     tag = finalAttrs.version;
-    hash = "sha256-lde0hkXJVZnv8rQrqy/FNNw96iMjMvzwAdZHl/vruMA=";
+    hash = "sha256-lf5fV+uAXl3GmFoBF9u5MsGENWAc83sA/TzmkuvUjNQ=";
   };
 
   ldflags = [
     "-X github.com/fosrl/cli/internal/version.Version=${finalAttrs.version}"
+    "-X github.com/fosrl/cli/internal/version.NewtVersionOverride=${fosrl-newt.version}"
+    "-X github.com/fosrl/cli/internal/config.ManagedBy=nix"
   ];
 
-  vendorHash = "sha256-Qp0fSkbjxGTo2FHq31oCH2JD13aCZdMwf/rS4lDygio=";
+  vendorHash = "sha256-2kspX9UE7qHF6CfJxILkUfjWohQSmIkKRe7JuYKq3WQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
