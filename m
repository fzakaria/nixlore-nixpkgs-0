From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testers.hasPkgConfigModules: Fix meta propagation
Date: Wed, 24 Jun 2026 13:30:08 +0000
Message-ID: <534949.patch.b8a0cab8d5dc@nixpkgs.nixlore.dev>
In-Reply-To: <534949@nixpkgs.nixlore.dev>
References: <534949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534949/commits/b8a0cab8d5dca0ac0278ff8027ae3d4d5145fd81
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs to forward `nonTeamMaintainers` instead of `maintainers`, because
the latter is autopopulated from the former, which in case of teams
means all teams members would be added as well.

This is what caused an update to curlMinimal to request individual team
members instead of the team itself: https://github.com/NixOS/nixpkgs/pull/534906
---
 pkgs/build-support/testers/hasPkgConfigModules/tester.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
index b0053820a3d2..b0b76f1e70d0 100644
--- a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
+++ b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
@@ -30,7 +30,7 @@ runCommand testName
       broken = throw "unused";
       insecure = throw "unused";
       license = throw "unused";
-      maintainers = throw "unused";
+      nonTeamMaintainers = throw "unused";
       teams = throw "unused";
       platforms = throw "unused";
       unfree = throw "unused";
