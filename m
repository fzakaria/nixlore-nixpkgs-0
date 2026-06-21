From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gitea: fix darwin build
Date: Sun, 21 Jun 2026 15:58:52 +0000
Message-ID: <533951.patch.5ecf727bd211@nixpkgs.nixlore.dev>
In-Reply-To: <533951@nixpkgs.nixlore.dev>
References: <533951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533951/commits/5ecf727bd21100a964a261fa5fbdd8cc795bc724
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ea7e4d21e3357b5b61dd47add60e945ca7af74f0)
---
 pkgs/by-name/gi/gitea/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
index e2a38e36b347..dfae5dbc37ec 100644
--- a/pkgs/by-name/gi/gitea/package.nix
+++ b/pkgs/by-name/gi/gitea/package.nix
@@ -39,6 +39,8 @@ let
       pnpm
     ];
 
+    __darwinAllowLocalNetworking = true;
+
     buildPhase = ''
       make frontend
     '';
