From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] weblate: make pythonRelaxDeps more robust
Date: Mon, 15 Jun 2026 13:57:32 +0000
Message-ID: <531965.patch.bb245a0d50e9@nixpkgs.nixlore.dev>
In-Reply-To: <531965@nixpkgs.nixlore.dev>
References: <531965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531965/commits/bb245a0d50e9142a2e4c2d565ced3cc777a3389b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6caed0ac68c1366601342568a6edc8fd5cddfae)
---
 pkgs/by-name/we/weblate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 892d9a778806..7d7514eedcf1 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -111,7 +111,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       ];
     in
     lib.concatMap (
-      p: if p == null || lib.elem p.pname coreDeps then [ ] else [ p.pname ]
+      p: if !p ? "pname" || lib.elem p.pname coreDeps then [ ] else [ p.pname ]
     ) finalAttrs.passthru.dependencies;
 
   dependencies =
