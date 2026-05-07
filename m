From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.mathcomp-ssreflect: fix dependencies
Date: Thu, 07 May 2026 09:13:42 +0000
Message-ID: <517608.patch.531d992ca0f4@nixpkgs.nixlore.dev>
In-Reply-To: <517608@nixpkgs.nixlore.dev>
References: <517608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517608/commits/531d992ca0f4c52ca5e80b480eb298849a2bdf9d
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependencies of this compat package were accidentally wrong.
---
 pkgs/development/coq-modules/mathcomp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
index 6cc86368fcfb..1cdfa1098ba2 100644
--- a/pkgs/development/coq-modules/mathcomp/default.nix
+++ b/pkgs/development/coq-modules/mathcomp/default.nix
@@ -273,8 +273,8 @@ if coq.rocqPackages ? mathcomp && version != "2.3.0" && version != "2.4.0" then
         ;
       pname = "mathcomp-ssreflect";
       propagatedBuildInputs = [
-        mc.boot
         mc.order
+        mc.finite-group
       ];
       preBuild = "cd ssreflect";
     };
