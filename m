From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beszel: build with no_self_update tag
Date: Fri, 13 Nov 2026 13:03:23 +0000
Message-ID: <587666.patch.bf777a7400ff@nixpkgs.nixlore.dev>
In-Reply-To: <587666@nixpkgs.nixlore.dev>
References: <587666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587666/commits/bf777a7400ffd0158441a6a4d47cc65ead163145
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`beszel-hub update` and `beszel-agent update` download a release binary
from GitHub and replace the running executable, which cannot work on a
read-only Nix store path and would bypass Nix anyway.

Since v0.21.2 upstream provides the `no_self_update` build tag for
package managers: `update` is hidden from the help output, prints
"self-update is disabled in this build; use your package manager to
update" and exits with status 1. Also pass the tag to the tests so the
upstream test for this behavior runs.

Ref: https://github.com/henrygd/beszel/issues/2724

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/be/beszel/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
index d69b2851a5ab..c98f5199b8ca 100644
--- a/pkgs/by-name/be/beszel/package.nix
+++ b/pkgs/by-name/be/beszel/package.nix
@@ -52,6 +52,8 @@ buildGo127Module (finalAttrs: {
     npmDepsHash = "sha256-pL4Qmi17CC4t6G/Mw/AgZUPf6cl0UPm75zfHVfrkoKI=";
   };
 
+  tags = [ "no_self_update" ];
+
   vendorHash = "sha256-VDFdCoVIB1idUo1Buek6Im4uwYMduYY/PEdSJFgLuFo=";
 
   preBuild = ''
@@ -82,7 +84,7 @@ buildGo127Module (finalAttrs: {
     in
     [
       "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$"
-      "-tags=testing,no_ui"
+      "-tags=testing,no_ui,no_self_update"
     ];
 
   postInstall = ''
