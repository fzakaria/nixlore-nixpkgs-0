From: "Gaute T. Ravndal" <tnhgrge@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs/command-not-found: fix eval
Date: Tue, 21 Apr 2026 14:28:41 +0000
Message-ID: <512102.patch.205b28d2ec70@nixpkgs.nixlore.dev>
In-Reply-To: <512102@nixpkgs.nixlore.dev>
References: <512102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512102/commits/205b28d2ec70c7f05592b71c3c67a265a89d75a3
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/command-not-found/command-not-found.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
index 51ec0922c4f7..e6ea41778172 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.nix
+++ b/nixos/modules/programs/command-not-found/command-not-found.nix
@@ -61,7 +61,7 @@ in
   config = lib.mkMerge [
     {
       programs.command-not-found = {
-        enable = lib.mkOptionDefault (builtins.pathExists cfg.dbPath);
+        enable = lib.mkDefault (builtins.pathExists cfg.dbPath);
         dbPath = pkgs.path + "/programs.sqlite";
       };
     }
