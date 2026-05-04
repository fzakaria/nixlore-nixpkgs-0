From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tetrd: remove CAP_DAC_OVERRIDE
Date: Mon, 04 May 2026 12:16:08 +0000
Message-ID: <516482.patch.df866b21b052@nixpkgs.nixlore.dev>
In-Reply-To: <516482@nixpkgs.nixlore.dev>
References: <516482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516482/commits/df866b21b052729901e79de47fa8a8507a0aeeae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's just a bonkers capability to hand out because a program uses
stupid paths that it does not have permissions on.

(cherry picked from commit b1732ebd4e638b52cdbae6af1f30cc9a325a4951)
---
 nixos/modules/services/networking/tetrd.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/tetrd.nix b/nixos/modules/services/networking/tetrd.nix
index 939c1227886f..2ee30badc1f8 100644
--- a/nixos/modules/services/networking/tetrd.nix
+++ b/nixos/modules/services/networking/tetrd.nix
@@ -86,17 +86,14 @@
 
           BindPaths = [
             "/etc/tetrd/resolv.conf:/etc/resolv.conf"
-            "/run"
-            "/var/log"
+            "/run/tetrd:/run"
           ];
 
           CapabilityBoundingSet = [
-            "CAP_DAC_OVERRIDE"
             "CAP_NET_ADMIN"
           ];
 
           AmbientCapabilities = [
-            "CAP_DAC_OVERRIDE"
             "CAP_NET_ADMIN"
           ];
         };
