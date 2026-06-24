From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] mariadb{,_106,_1011,_114,_118}: specify mainProgram for client and server
Date: Wed, 24 Jun 2026 21:00:18 +0000
Message-ID: <535075.patch.d4b77de4a039@nixpkgs.nixlore.dev>
In-Reply-To: <535075@nixpkgs.nixlore.dev>
References: <535075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535075/commits/d4b77de4a03992635d3bfbcaa084646fb6c906a3
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

precondition for using the client package's lib.getExe in the NixOS test
of all MySQL-ish flavours
---
 pkgs/servers/sql/mariadb/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 347a8f318b0a..c662d3b52248 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -256,6 +256,10 @@ let
             mv "$libmysqlclient_path" "$out"/lib/libmysqlclient${libExt}
             ln -sv libmysqlclient${libExt} "$out"/lib/libmysqlclient_r${libExt}
           '';
+
+          meta = common.meta // {
+            mainProgram = "mariadb";
+          };
         }
       );
     in
@@ -387,6 +391,10 @@ let
           inherit client;
           server = finalAttrs.finalPackage;
         };
+
+        meta = common.meta // {
+          mainProgram = "mariadbd";
+        };
       }
     );
 in
