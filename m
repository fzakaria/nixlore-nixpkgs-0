From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.kimai: migrate to systemd-nspawn
Date: Sun, 23 Aug 2026 20:33:55 +0000
Message-ID: <555849.patch.e46382aec5ab@nixpkgs.nixlore.dev>
In-Reply-To: <555849@nixpkgs.nixlore.dev>
References: <555849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555849/commits/e46382aec5aba003e38cffc1deb36339af2266c8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/kimai.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/kimai.nix b/nixos/tests/kimai.nix
index 526aa7faeeb6..35a4e6c79b51 100644
--- a/nixos/tests/kimai.nix
+++ b/nixos/tests/kimai.nix
@@ -4,7 +4,7 @@
   name = "kimai";
   meta.maintainers = with lib.maintainers; [ peat-psuwit ];
 
-  nodes.machine =
+  containers.machine =
     { ... }:
     {
       services.kimai.sites."localhost" = {
