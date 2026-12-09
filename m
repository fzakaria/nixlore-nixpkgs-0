From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.acme.http01-builtin: test with EC256 certificate
Date: Wed, 09 Dec 2026 23:19:41 +0000
Message-ID: <600089.patch.6ae4ca5079d5@nixpkgs.nixlore.dev>
In-Reply-To: <600089@nixpkgs.nixlore.dev>
References: <600089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600089/commits/6ae4ca5079d5dd2cb4c3a39888851e7a21a368e0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pebble doesn't seem to support P-521

(cherry picked from commit d5a22992f29d3c7757215ff93c29cf3cf260e50f)
---
 nixos/tests/acme/http01-builtin.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
index 026301d4465b..bc7a72acbe44 100644
--- a/nixos/tests/acme/http01-builtin.nix
+++ b/nixos/tests/acme/http01-builtin.nix
@@ -105,7 +105,7 @@ in
           };
 
           keytype.configuration = {
-            security.acme.certs."${config.networking.fqdn}".keyType = "ec384";
+            security.acme.certs."${config.networking.fqdn}".keyType = "ec256";
           };
 
           accountkeytype.configuration = {
@@ -398,7 +398,7 @@ in
           switch_to(builtin, "keytype")
           builtin.wait_for_unit("renew-triggered.target")
 
-          check_key_bits(builtin, cert, 384)
+          check_key_bits(builtin, cert, 256)
           # keyType should only change the cert, but not the account
           builtin.succeed("test $(ls -1 /var/lib/acme/.lego/accounts | tee /dev/stderr | wc -l) -eq 1")
           check_permissions(builtin, cert, "acme")
