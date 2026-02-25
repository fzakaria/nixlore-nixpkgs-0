From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] szurubooru: reuse sqlalchemy_1_3
Date: Wed, 25 Feb 2026 22:12:54 +0000
Message-ID: <494169.patch.c9f97f6697b0@nixpkgs.nixlore.dev>
In-Reply-To: <494169@nixpkgs.nixlore.dev>
References: <494169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494169/commits/c9f97f6697b0c32982891a51c6e2aaa8dbad1c8a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The override of sqlalchemy broke when it was moved to finalAttrs. Use a
proper package instead. This is fine, since 1.3.x was a major tree before
1.4.x broke compat and still builds/tests fine.
---
 pkgs/servers/web-apps/szurubooru/server.nix | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/servers/web-apps/szurubooru/server.nix b/pkgs/servers/web-apps/szurubooru/server.nix
index 910b9fc6a538..575ccc977009 100644
--- a/pkgs/servers/web-apps/szurubooru/server.nix
+++ b/pkgs/servers/web-apps/szurubooru/server.nix
@@ -21,17 +21,6 @@ let
         };
         doCheck = false;
       });
-
-      sqlalchemy = super.sqlalchemy.overridePythonAttrs (oldAttrs: rec {
-        version = "1.3.23";
-        src = fetchPypi {
-          pname = "SQLAlchemy";
-          inherit version;
-          sha256 = "sha256-b8ozZyV4Zm9lfBMVUsTviXnBYG5JT3jNUZl0LfsmkYs=";
-        };
-
-        doCheck = false;
-      });
     })
   ];
 
@@ -65,7 +54,7 @@ python.pkgs.buildPythonApplication {
     pyrfc3339
     pytz
     pyyaml
-    sqlalchemy
+    sqlalchemy_1_3
     yt-dlp
   ];
 
