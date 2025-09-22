From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/75] nixos/cassandra: foldl map -> lib.concatMapStringsSep
Date: Mon, 22 Sep 2025 23:31:52 +0000
Message-ID: <445357.patch.7e9c1e9f3bf6@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/7e9c1e9f3bf62445cc73c949e0ccbb269e7a5b88
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/cassandra.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
index 27b7a5b94db2..0b28e1c4cb07 100644
--- a/nixos/modules/services/databases/cassandra.nix
+++ b/nixos/modules/services/databases/cassandra.nix
@@ -7,6 +7,7 @@
 
 let
   inherit (lib)
+    concatMapStringsSep
     concatStringsSep
     flip
     literalMD
@@ -95,9 +96,9 @@ let
     '';
   };
 
-  defaultJmxRolesFile = builtins.foldl' (left: right: left + right) "" (
-    map (role: "${role.username} ${role.password}") cfg.jmxRoles
-  );
+  defaultJmxRolesFile = concatMapStringsSep "" (
+    role: "${role.username} ${role.password}"
+  ) cfg.jmxRoles;
 
   fullJvmOptions =
     cfg.jvmOpts
