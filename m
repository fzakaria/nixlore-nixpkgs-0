From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] jprofiler: fix unpackPhase
Date: Fri, 11 Sep 2026 02:41:08 +0000
Message-ID: <562093.patch.1434752e6c8d@nixpkgs.nixlore.dev>
In-Reply-To: <562093@nixpkgs.nixlore.dev>
References: <562093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562093/commits/1434752e6c8d255575f5d6ab2f4a62a914a884ea
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add 7zz -snld to allow symlinks with ../ component.
---
 pkgs/by-name/jp/jprofiler/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jp/jprofiler/package.nix b/pkgs/by-name/jp/jprofiler/package.nix
index 3e380282639a..b3edb81d81cd 100644
--- a/pkgs/by-name/jp/jprofiler/package.nix
+++ b/pkgs/by-name/jp/jprofiler/package.nix
@@ -105,7 +105,7 @@ let
     unpackPhase = ''
       runHook preUnpack
 
-      7zz x $src -x!JProfiler/\[\]
+      7zz x -snld $src -x!JProfiler/\[\]
 
       runHook postUnpack
     '';
