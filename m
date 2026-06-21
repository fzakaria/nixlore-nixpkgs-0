From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gitea: fix darwin build
Date: Sun, 21 Jun 2026 17:11:41 +0000
Message-ID: <533967.patch.ea7e4d21e335@nixpkgs.nixlore.dev>
In-Reply-To: <533967@nixpkgs.nixlore.dev>
References: <533967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533967/commits/ea7e4d21e3357b5b61dd47add60e945ca7af74f0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
