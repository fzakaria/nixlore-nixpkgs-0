From: "rczb" <rc-zb@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rime-latex: change updater to unstableGitUpdater
Date: Sat, 31 Jan 2026 13:33:09 +0000
Message-ID: <485623.patch.e8f96e89f69c@nixpkgs.nixlore.dev>
In-Reply-To: <485623@nixpkgs.nixlore.dev>
References: <485623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485623/commits/e8f96e89f69c44797be4841ad91579fd48ec5dc7
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-latex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rime-latex/package.nix b/pkgs/by-name/ri/rime-latex/package.nix
index 3f9ac9a86cdb..7f29242c5379 100644
--- a/pkgs/by-name/ri/rime-latex/package.nix
+++ b/pkgs/by-name/ri/rime-latex/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   stdenvNoCC,
-  nix-update-script,
+  unstableGitUpdater,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = unstableGitUpdater { };
 
   meta = {
     description = "Typing LaTeX math symbols in RIME";
