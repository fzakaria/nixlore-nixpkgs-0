From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] weblate: skip null packages in relaxDeps logic
Date: Mon, 15 Jun 2026 13:57:31 +0000
Message-ID: <531965.patch.2db122599bfd@nixpkgs.nixlore.dev>
In-Reply-To: <531965@nixpkgs.nixlore.dev>
References: <531965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531965/commits/2db122599bfd4ec497a359851e26b96a01d85310
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes eval on staging, because there Python 3.14 is the default and
backports-zstd is null, because it is included by default.

(cherry picked from commit 0fd69dc26c5423235f2e30ea94eded99cb38b8dc)
---
 pkgs/by-name/we/weblate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index d2c7f00cb18d..892d9a778806 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -111,7 +111,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       ];
     in
     lib.concatMap (
-      p: if lib.elem p.pname coreDeps then [ ] else [ p.pname ]
+      p: if p == null || lib.elem p.pname coreDeps then [ ] else [ p.pname ]
     ) finalAttrs.passthru.dependencies;
 
   dependencies =
