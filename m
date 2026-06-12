From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] meta.problems: Enable maintainerless warnings by default
Date: Fri, 12 Jun 2026 23:05:40 +0000
Message-ID: <531180.patch.b2dd4710f6a8@nixpkgs.nixlore.dev>
In-Reply-To: <531180@nixpkgs.nixlore.dev>
References: <531180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531180/commits/b2dd4710f6a8be0ab967c6b6bd41ae4d79401ee8
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 4fc6dea92528..b0e0897fdd41 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -559,10 +559,10 @@ in
         kind = "removal";
         handler = "warn";
       }
-      (lib.mkIf (lib.elem "maintainerless" config.showDerivationWarnings) {
+      {
         kind = "maintainerless";
         handler = "warn";
-      })
+      }
     ];
   };
 
