From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.cloudlog: migrate to systemd-nspawn
Date: Sun, 23 Aug 2026 07:05:56 +0000
Message-ID: <555650.patch.83ad70ffb06c@nixpkgs.nixlore.dev>
In-Reply-To: <555650@nixpkgs.nixlore.dev>
References: <555650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555650/commits/83ad70ffb06c66aa2294206f41981b695d112d7f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/cloudlog.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/cloudlog.nix b/nixos/tests/cloudlog.nix
index a86e78289877..f067e82943ad 100644
--- a/nixos/tests/cloudlog.nix
+++ b/nixos/tests/cloudlog.nix
@@ -1,7 +1,7 @@
 { pkgs, ... }:
 {
   name = "cloudlog";
-  nodes = {
+  containers = {
     machine = {
       services.mysql.package = pkgs.mariadb;
       services.cloudlog.enable = true;
