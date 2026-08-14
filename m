From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] eclipse-mat: set the window class on linux
Date: Fri, 14 Aug 2026 20:33:12 +0000
Message-ID: <552770.patch.75726da3a284@nixpkgs.nixlore.dev>
In-Reply-To: <552770@nixpkgs.nixlore.dev>
References: <552770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552770/commits/75726da3a284cfe2a8bad7ab0fa47f3221996be6
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The window's app_id is "Eclipse Memory Analyzer", which matches neither
the desktop file id nor the launcher's -name, so shells cannot map a
running window back to the entry and show no icon for it.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/ec/eclipse-mat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
index 419a10c0f382..69d33022cbda 100644
--- a/pkgs/by-name/ec/eclipse-mat/package.nix
+++ b/pkgs/by-name/ec/eclipse-mat/package.nix
@@ -103,6 +103,7 @@ stdenvNoCC.mkDerivation (
           "Development"
           "Profiling"
         ];
+        startupWMClass = "Eclipse Memory Analyzer";
       })
     ];
 
