From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/wrappers: prefer toShellVar over manually constructing bash array
Date: Sun, 22 Mar 2026 21:19:19 +0000
Message-ID: <502310.patch.acab862fb552@nixpkgs.nixlore.dev>
In-Reply-To: <502310@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310/commits/acab862fb5520bc704df07d833c5ae6f533b9cf4
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/wrappers/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 52a2711e9dff..8ad05bd91b66 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -371,8 +371,7 @@ in
 
           echo -n "Checking that Nix store paths of all wrapped programs exist... "
 
-          declare -A wrappers
-          ${lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "wrappers['${n}']='${v.source}'") wrappers)}
+          ${lib.toShellVar "wrappers" (lib.mapAttrs (n: v: v.source) wrappers)}
 
           for name in "''${!wrappers[@]}"; do
             path="''${wrappers[$name]}"
