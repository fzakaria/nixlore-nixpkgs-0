From: "Tomas Rivera" <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] project-graph: fix versionCheckHook phase
Date: Sun, 31 May 2026 16:51:20 +0000
Message-ID: <526416.patch.bd5cf70ec280@nixpkgs.nixlore.dev>
In-Reply-To: <526416@nixpkgs.nixlore.dev>
References: <526416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526416/commits/bd5cf70ec2800ed1c0106b0e3801637c76b01f33
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/project-graph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
index 46a74d44b707..fd76987bf72c 100644
--- a/pkgs/by-name/pr/project-graph/package.nix
+++ b/pkgs/by-name/pr/project-graph/package.nix
@@ -75,9 +75,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoRoot = "app/src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  docheck = true;
+  doInstallCheck = true;
 
-  nativeCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru.updateScript = nix-update-script { };
 
