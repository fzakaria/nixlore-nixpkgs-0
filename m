From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] appimage-run: set pname and version
Date: Mon, 10 Aug 2026 10:38:07 +0000
Message-ID: <551089.patch.76378016ad18@nixpkgs.nixlore.dev>
In-Reply-To: <551089@nixpkgs.nixlore.dev>
References: <551089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551089/commits/76378016ad18d3122f121efb0bbd8ebe69a0d0ac
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/appimage-run/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/appimage-run/default.nix b/pkgs/tools/package-management/appimage-run/default.nix
index 107da1eb8842..cf560ec96823 100644
--- a/pkgs/tools/package-management/appimage-run/default.nix
+++ b/pkgs/tools/package-management/appimage-run/default.nix
@@ -30,7 +30,8 @@ let
 in
 buildFHSEnv (
   lib.recursiveUpdate fhsArgs {
-    inherit name;
+    pname = name;
+    version = "0";
 
     targetPkgs = pkgs: [ appimageTools.appimage-exec ] ++ fhsArgs.targetPkgs pkgs ++ extraPkgs pkgs;
     runScript = "appimage-exec.sh";
