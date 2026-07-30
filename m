From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] DEBUG-CI: build magit on hydra
Date: Thu, 30 Jul 2026 01:54:39 +0000
Message-ID: <547277.patch.1693817f137c@nixpkgs.nixlore.dev>
In-Reply-To: <547277@nixpkgs.nixlore.dev>
References: <547277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547277/commits/1693817f137c397b3a802d976282bd6fb761133c
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix         | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 66941ed76987..bae97624e9f5 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -416,7 +416,11 @@ let
             '';
           });
 
-          magit = buildWithGit super.magit;
+          magit = (buildWithGit super.magit).overrideAttrs (old: {
+            meta = old.meta // {
+              hydraPlatforms = [ "x86_64-linux" ];
+            };
+          });
 
           magit-find-file = buildWithGit super.magit-find-file;
 
