From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/34] emacsPackages.emacs-application-framework: builtins.concatLists map -> builtins.concatMap
Date: Sun, 26 Oct 2025 11:13:15 +0000
Message-ID: <455788.patch.bb41ec2e61e4@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/bb41ec2e61e45c9495260fe88c4999d5c99e629a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/emacs-application-framework/package.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/package.nix
index 09acf5c1c472..c567b85c8fbf 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/package.nix
@@ -36,7 +36,7 @@ let
     )
   ]
   ++ appPythonDeps;
-  pythonPkgs = ps: builtins.concatLists (map (f: f ps) pythonPackageLists);
+  pythonPkgs = ps: builtins.concatMap (f: f ps) pythonPackageLists;
   pythonEnv = python3.withPackages pythonPkgs;
 
   wmctrlExe = lib.getExe wmctrl;
