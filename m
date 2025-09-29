From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixosTests.powerdns: pkgs.powerdns -> pkgs.pdns
Date: Mon, 29 Sep 2025 23:24:29 +0000
Message-ID: <447341.patch.c9123aa04857@nixpkgs.nixlore.dev>
In-Reply-To: <447341@nixpkgs.nixlore.dev>
References: <447341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447341/commits/c9123aa0485784387e53c9e9cec187d6ff50185a
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/powerdns.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/powerdns.nix b/nixos/tests/powerdns.nix
index f3eea53c3367..8357007facc7 100644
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
