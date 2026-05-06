From: "d-r-a-b" <107967151+d-r-a-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/command-not-found: don't require lib.mkForce to set dbPath
Date: Wed, 06 May 2026 14:17:29 +0000
Message-ID: <517324.patch.f99d745319e6@nixpkgs.nixlore.dev>
In-Reply-To: <517324@nixpkgs.nixlore.dev>
References: <517324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517324/commits/f99d745319e6a3fc840d5785f7afb1fc9774df3d
X-GitHub-Login: d-r-a-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
