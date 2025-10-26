From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] nixos/cassandra: foldl map -> lib.concatMapStringsSep
Date: Sun, 26 Oct 2025 11:13:08 +0000
Message-ID: <455792.patch.5842e3a0c188@nixpkgs.nixlore.dev>
In-Reply-To: <455792@nixpkgs.nixlore.dev>
References: <455792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455792/commits/5842e3a0c18845f1beedba5578fb8305a8e67498
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/cassandra.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
index 2161fc13ea59..4d880e27d93e 100644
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
