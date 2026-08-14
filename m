From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests/mediawiki: reduce code duplication
Date: Fri, 14 Aug 2026 20:50:18 +0000
Message-ID: <552777.patch.478ef0a5bad9@nixpkgs.nixlore.dev>
In-Reply-To: <552777@nixpkgs.nixlore.dev>
References: <552777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552777/commits/478ef0a5bad9110485f114839bc140c49387ef1f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mediawiki.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/mediawiki.nix b/nixos/tests/mediawiki.nix
index 14c1efe5078b..1257a42f30e3 100644
--- a/nixos/tests/mediawiki.nix
+++ b/nixos/tests/mediawiki.nix
@@ -4,12 +4,16 @@ let
   shared =
     { pkgs, ... }:
     {
-      services.mediawiki.enable = true;
-      services.mediawiki.httpd.virtualHost.hostName = "localhost";
-      services.mediawiki.httpd.virtualHost.adminAddr = "root@example.com";
-      services.mediawiki.passwordFile = pkgs.writeText "password" "correcthorsebatterystaple";
-      services.mediawiki.extensions = {
-        ParserFunctions = null;
+      services.mediawiki = {
+        enable = true;
+        httpd.virtualHost = {
+          hostName = "localhost";
+          adminAddr = "root@example.com";
+        };
+        passwordFile = pkgs.writeText "password" "correcthorsebatterystaple";
+        extensions = {
+          ParserFunctions = null;
+        };
       };
     };
 
