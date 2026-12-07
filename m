From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/h2o: use importJSON over pipe
Date: Mon, 07 Dec 2026 05:46:05 +0000
Message-ID: <598618.patch.60b482f746f3@nixpkgs.nixlore.dev>
In-Reply-To: <598618@nixpkgs.nixlore.dev>
References: <598618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598618/commits/60b482f746f366094c1013a2da3b215ff1de9e50
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/h2o/default.nix        | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
index 0bd1dc01ed1a..fc715832a3c7 100644
--- a/nixos/modules/services/web-servers/h2o/default.nix
+++ b/nixos/modules/services/web-servers/h2o/default.nix
@@ -85,17 +85,12 @@ let
         # `nixos/tests/web-servers/h2o/tls-recommendations.nix`
         # & run with `nix-build -A nixosTests.h2o.tls-recommendations`
         version = "6.0";
-        guidelinesJSON =
-          lib.pipe
-            {
-              url = "https://data.tlsref.org/guidelines/${version}.json";
-              sha256 = "sha256-1ofshHUkrbumHUa+QBgvbK/dctjTcgpTtt+5gqy1wig=";
-            }
-            [
-              pkgs.fetchurl
-              builtins.readFile
-              builtins.fromJSON
-            ];
+        guidelinesJSON = lib.importJSON (
+          pkgs.fetchurl {
+            url = "https://data.tlsref.org/guidelines/${version}.json";
+            sha256 = "sha256-1ofshHUkrbumHUa+QBgvbK/dctjTcgpTtt+5gqy1wig=";
+          }
+        );
       in
       guidelinesJSON.configurations
     else
