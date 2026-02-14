From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.miniflux: remove apparmor
Date: Sat, 14 Feb 2026 02:45:48 +0000
Message-ID: <490278.patch.533498ea0a38@nixpkgs.nixlore.dev>
In-Reply-To: <490278@nixpkgs.nixlore.dev>
References: <490278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490278/commits/533498ea0a3814ad7efbf1f5a1f299a33866faaa
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/miniflux.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/tests/miniflux.nix b/nixos/tests/miniflux.nix
index 549dd4966439..3bdf4480e7e2 100644
--- a/nixos/tests/miniflux.nix
+++ b/nixos/tests/miniflux.nix
@@ -29,7 +29,6 @@ in
     default =
       { ... }:
       {
-        security.apparmor.enable = true;
         services.miniflux = {
           enable = true;
           inherit adminCredentialsFile;
@@ -39,7 +38,6 @@ in
     withoutSudo =
       { ... }:
       {
-        security.apparmor.enable = true;
         services.miniflux = {
           enable = true;
           inherit adminCredentialsFile;
@@ -50,7 +48,6 @@ in
     customized =
       { ... }:
       {
-        security.apparmor.enable = true;
         services.miniflux = {
           enable = true;
           config = {
@@ -85,7 +82,6 @@ in
     externalDb =
       { ... }:
       {
-        security.apparmor.enable = true;
         services.miniflux = {
           enable = true;
           createDatabaseLocally = false;
@@ -109,7 +105,6 @@ in
       machine.succeed(
           f"curl 'http://localhost:{port}/v1/me' -u '{user}' -H Content-Type:application/json | grep '\"is_admin\":true'"
       )
-      machine.fail('journalctl -b --no-pager --grep "^audit: .*apparmor=\\"DENIED\\""')
 
     default.start()
     withoutSudo.start()
