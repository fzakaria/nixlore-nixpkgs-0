From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.acme.http01-builtin: test with EC256 certificate
Date: Thu, 03 Dec 2026 17:19:44 +0000
Message-ID: <597121.patch.bec9d3e13c55@nixpkgs.nixlore.dev>
In-Reply-To: <597121@nixpkgs.nixlore.dev>
References: <597121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597121/commits/bec9d3e13c55b5bcca0fe97e4fd39f1952eecd16
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pebble doesn't seem to support P-521
---
 nixos/tests/acme/http01-builtin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
index fa4dc63b7af5..0250534fad4c 100644
--- a/nixos/tests/acme/http01-builtin.nix
+++ b/nixos/tests/acme/http01-builtin.nix
@@ -94,7 +94,7 @@ in
           };
 
           keytype.configuration = {
-            security.acme.certs."${config.networking.fqdn}".keyType = "ec384";
+            security.acme.certs."${config.networking.fqdn}".keyType = "ec256";
           };
 
           # Perform http-01 test again, but using the pre-24.05 account hashing
@@ -309,7 +309,7 @@ in
 
               {jq} -e '
                 .origin == "migration"
-                and .keyType == "EC256"
+                and .keyType == "EC384"
                 and .server == "https://acme.test/dir"
                 and .registration.status == "valid"
                 and (.registration.accountURL | startswith("https://acme.test/"))
@@ -402,7 +402,7 @@ in
           switch_to(builtin, "keytype")
           builtin.wait_for_unit("renew-triggered.target")
 
-          check_key_bits(builtin, cert, 384)
+          check_key_bits(builtin, cert, 256)
           # keyType is part of the accountHash, thus a new account will be created
           builtin.succeed("test $(ls -1 /var/lib/acme/.lego/accounts | tee /dev/stderr | wc -l) -eq 2")
           check_permissions(builtin, cert, "acme")
