From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.powerdns: fix evaluation
Date: Thu, 23 Apr 2026 11:47:35 +0000
Message-ID: <512752.patch.93cb66fde15d@nixpkgs.nixlore.dev>
In-Reply-To: <512752@nixpkgs.nixlore.dev>
References: <512752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512752/commits/93cb66fde15d1b09f8a105f88a404ec8b69d601a
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/powerdns.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/powerdns.nix b/nixos/tests/powerdns.nix
index 2813fa89bee5..b1d368e72134 100644
--- a/nixos/tests/powerdns.nix
+++ b/nixos/tests/powerdns.nix
@@ -30,7 +30,7 @@
 
       environment.systemPackages = with pkgs; [
         dnsutils
-        powerdns
+        pdns
         mariadb
       ];
     };
@@ -43,7 +43,7 @@
     with subtest("Loading the MySQL schema works"):
         server.succeed(
             "sudo -u pdns mysql -u pdns -D powerdns <"
-            "${pkgs.powerdns}/share/doc/pdns/schema.mysql.sql"
+            "${pkgs.pdns}/share/doc/pdns/schema.mysql.sql"
         )
 
     with subtest("PowerDNS server starts"):
