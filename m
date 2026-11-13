From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb_106: mark as insecure
Date: Fri, 13 Nov 2026 13:08:12 +0000
Message-ID: <587669.patch.f54a24eb519e@nixpkgs.nixlore.dev>
In-Reply-To: <587669@nixpkgs.nixlore.dev>
References: <587669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587669/commits/f54a24eb519e000e7088746ba2f332e735bdf8e7
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EOL for multiple months.
---
 pkgs/servers/sql/mariadb/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 8e21cf423a73..6d100f4ac718 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -228,6 +228,9 @@ let
             thoughtpolice
           ];
           platforms = lib.platforms.all;
+          knownVulnerabilities = lib.optionals (lib.versions.majorMinor version == "10.6") [
+            "MariaDB 10.6 reached its end of life in July 2026"
+          ];
         };
       };
 
