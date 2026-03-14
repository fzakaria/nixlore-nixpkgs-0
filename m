From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/eval/compare/maintainers: Handle nonexistent attribute in changedByNameAttrPaths
Date: Sat, 14 Mar 2026 07:11:55 +0000
Message-ID: <499768.patch.4591e67052c9@nixpkgs.nixlore.dev>
In-Reply-To: <499768@nixpkgs.nixlore.dev>
References: <499768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499768/commits/4591e67052c99342fa01d571aa8903d45bd04c35
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could happen if a new package was added in pkgs/by-name

(cherry picked from commit ce70a9e6b4a7a88d5cee8905858061ae95fb258c)
---
 ci/eval/compare/maintainers.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
index 0594d13e8b7a..a471aa769ff2 100644
--- a/ci/eval/compare/maintainers.nix
+++ b/ci/eval/compare/maintainers.nix
@@ -96,6 +96,8 @@ let
     (lib.filter (path: lib.length path > 3))
     (map (path: lib.elemAt path 3))
     (map lib.singleton)
+    # Filter out new packages
+    (lib.filter (attrPath: lib.hasAttrByPath attrPath pkgs))
   ];
 
   # An attribute can appear in affected *and* touched
