From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixosTests.powerdns: update pdnsutil syntax for pdns 5.0
Date: Mon, 29 Sep 2025 23:24:28 +0000
Message-ID: <447341.patch.db9daa27f465@nixpkgs.nixlore.dev>
In-Reply-To: <447341@nixpkgs.nixlore.dev>
References: <447341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447341/commits/db9daa27f4659493976be16ead77802f09619ae6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/powerdns.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/powerdns.nix b/nixos/tests/powerdns.nix
index 2813fa89bee5..f3eea53c3367 100644
--- a/nixos/tests/powerdns.nix
+++ b/nixos/tests/powerdns.nix
@@ -53,8 +53,8 @@
     with subtest("Adding an example zone works"):
         # Extract configuration file needed by pdnsutil
         pdnsutil = "sudo -u pdns pdnsutil "
-        server.succeed(f"{pdnsutil} create-zone example.com ns1.example.com")
-        server.succeed(f"{pdnsutil} add-record  example.com ns1 A 192.168.1.2")
+        server.succeed(f"{pdnsutil} zone  create example.com ns1.example.com")
+        server.succeed(f"{pdnsutil} rrset add    example.com ns1.example.com A 192.168.1.2")
 
     with subtest("Querying the example zone works"):
         reply = server.succeed("dig +noall +answer ns1.example.com @127.0.0.1")
