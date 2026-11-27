From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.iris: now depends on elpi
Date: Fri, 27 Nov 2026 14:35:13 +0000
Message-ID: <594198.patch.ddb77e4e0b28@nixpkgs.nixlore.dev>
In-Reply-To: <594198@nixpkgs.nixlore.dev>
References: <594198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594198/commits/ddb77e4e0b286e936574732ce942f03527cc423f
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/iris/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/iris/default.nix b/pkgs/development/rocq-modules/iris/default.nix
index 8aed6e9e6629..c51c9782c0cf 100644
--- a/pkgs/development/rocq-modules/iris/default.nix
+++ b/pkgs/development/rocq-modules/iris/default.nix
@@ -3,6 +3,7 @@
   mkRocqDerivation,
   rocq-core,
   stdpp,
+  rocq-elpi,
   version ? null,
 }:
 
@@ -61,5 +62,12 @@ let
       ];
     };
   };
+  patched-derivation1 = derivation.overrideAttrs (
+    o:
+    lib.optionalAttrs (o.version != null && (o.version == "dev" || lib.versions.isGt "4.5.0" o.version))
+      {
+        propagatedBuildInputs = o.propagatedBuildInputs ++ [ rocq-elpi ];
+      }
+  );
 in
-derivation
+patched-derivation1
