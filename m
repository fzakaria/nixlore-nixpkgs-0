From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/eval/compare/maintainers: Handle nonexistent attribute in changedByNameAttrPaths
Date: Sat, 14 Mar 2026 06:14:21 +0000
Message-ID: <499760.patch.ce70a9e6b4a7@nixpkgs.nixlore.dev>
In-Reply-To: <499760@nixpkgs.nixlore.dev>
References: <499760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499760/commits/ce70a9e6b4a7a88d5cee8905858061ae95fb258c
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could happen if a new package was added in pkgs/by-name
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
