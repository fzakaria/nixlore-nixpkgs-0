From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/ISSUE_TEMPLATE: ask for nix-build reproducer instead of flake.nix
Date: Fri, 11 Dec 2026 08:35:04 +0000
Message-ID: <600679.patch.1311e4c78fdd@nixpkgs.nixlore.dev>
In-Reply-To: <600679@nixpkgs.nixlore.dev>
References: <600679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600679/commits/1311e4c78fdd0c81d517a7dfdac1b2c138856c9a
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flakes is an *experimental* Nix feature; we shouldn't actively push
users to enable it.
---
 .github/ISSUE_TEMPLATE/01_bug_report.yml | 22 +++++-----------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/.github/ISSUE_TEMPLATE/01_bug_report.yml b/.github/ISSUE_TEMPLATE/01_bug_report.yml
index afe79c62de1b..e5769ea07f44 100644
--- a/.github/ISSUE_TEMPLATE/01_bug_report.yml
+++ b/.github/ISSUE_TEMPLATE/01_bug_report.yml
@@ -62,27 +62,15 @@ body:
       description: |
         A reproducer that another person can run is the fastest way to get this fixed.
 
-        Please paste a `flake.nix` that triggers the bug, pinned to the Nixpkgs revision you tested, and say which command triggers it.
+        Please paste a `nix-build` command line that triggers the bug, with the pinned Nixpkgs revision.
 
-        ```nix
-        {
-          inputs.nixpkgs.url = "github:NixOS/nixpkgs/REVISION";
-
-          outputs =
-            { nixpkgs, ... }:
-            let
-              system = "x86_64-linux";
-              pkgs = nixpkgs.legacyPackages.${system};
-            in
-            {
-              packages.${system}.default = pkgs.PACKAGENAME;
-            };
-        }
+        ```bash
+        nix-build -E 'let nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/REVISION.tar.gz"; pkgs = import nixpkgs { config = {}; overlays = []; }; in pkgs.PACKAGENAME'
         ```
 
-        If the reproducer needs more files than `flake.nix`, link to them in **Steps to reproduce**.
+        If the Nix expression is too big for a simple command line, put it in one or more files and link to them in **Steps to reproduce**.
 
-        If this bug cannot be reduced to a flake, leave this empty and make sure **Steps to reproduce** gives a reviewer everything they need to see it themselves.
+        If this bug cannot be reduced to a Nix expression, leave this empty and make sure **Steps to reproduce** gives a reviewer everything they need to see it themselves.
       render: "nix"
     validations:
       required: false
