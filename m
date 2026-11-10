From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] gz-math: fix updateScript
Date: Tue, 10 Nov 2026 05:35:12 +0000
Message-ID: <585926.patch.411cedabbfdd@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/411cedabbfdd1be024b5a7c7260bac6fcce7aa55
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/gz/gz-math/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
index e40567f58b9e..442bbd8bb98b 100644
--- a/pkgs/by-name/gz/gz-math/package.nix
+++ b/pkgs/by-name/gz/gz-math/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     # bulk updater selects wrong tag
     skipBulkUpdates = true;
     updateScript = nix-update-script {
-      extraArgs = [ "--version-regex=gz-math(.*)" ];
+      extraArgs = [ "--version-regex=^gz-math\\d+_(\\d+\\.\\d+\\.\\d+)$" ];
     };
   };
 
