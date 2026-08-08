From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "emacsPackages.wat-mode: switch to `nix-update-script`"
Date: Sat, 08 Aug 2026 14:16:48 +0000
Message-ID: <550498.patch.ee25ee122ff3@nixpkgs.nixlore.dev>
In-Reply-To: <550498@nixpkgs.nixlore.dev>
References: <550498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550498/commits/ee25ee122ff3fa54bc05203e01b601b14b756fea
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 834b0372be09558397517c96526d94ab67166221.

There is no good reason for this change.
---
 .../emacs/elisp-packages/manual-packages/wat-mode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix
index b5ea34f0b32b..e4bb260d14b4 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix
@@ -2,7 +2,7 @@
   lib,
   melpaBuild,
   fetchFromGitHub,
-  nix-update-script,
+  unstableGitUpdater,
 }:
 
 melpaBuild {
@@ -16,7 +16,7 @@ melpaBuild {
     hash = "sha256-jV5V3TRY+D3cPSz3yFwVWn9yInhGOYIaUTPEhsOBxto=";
   };
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
 
   meta = {
     homepage = "https://github.com/devonsparks/wat-mode";
