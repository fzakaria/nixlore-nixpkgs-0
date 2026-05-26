From: "d-r-a-b" <107967151+d-r-a-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/command-not-found: don't require lib.mkForce to set dbPath
Date: Tue, 26 May 2026 20:37:44 +0000
Message-ID: <524578.patch.c8b332ba4f89@nixpkgs.nixlore.dev>
In-Reply-To: <524578@nixpkgs.nixlore.dev>
References: <524578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524578/commits/c8b332ba4f89bbb30d32cc9e9109719448a9a207
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f99d745319e6a3fc840d5785f7afb1fc9774df3d)
---
 nixos/modules/programs/command-not-found/command-not-found.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
index e6ea41778172..03117e573cf1 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.nix
+++ b/nixos/modules/programs/command-not-found/command-not-found.nix
@@ -62,7 +62,7 @@ in
     {
       programs.command-not-found = {
         enable = lib.mkDefault (builtins.pathExists cfg.dbPath);
-        dbPath = pkgs.path + "/programs.sqlite";
+        dbPath = lib.mkDefault (pkgs.path + "/programs.sqlite");
       };
     }
 
