From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rocqPackages.coinduction: now depends on elpi
Date: Wed, 18 Nov 2026 14:56:02 +0000
Message-ID: <589945.patch.2368c37cb4e0@nixpkgs.nixlore.dev>
In-Reply-To: <589945@nixpkgs.nixlore.dev>
References: <589945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589945/commits/2368c37cb4e0ef3f54a6d14f4e4579a8fbf2eb9f
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/coinduction/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/coinduction/default.nix b/pkgs/development/rocq-modules/coinduction/default.nix
index 40f81095f00d..f8b92c9e329d 100644
--- a/pkgs/development/rocq-modules/coinduction/default.nix
+++ b/pkgs/development/rocq-modules/coinduction/default.nix
@@ -3,6 +3,7 @@
   mkCoqDerivation,
   coq,
   stdlib,
+  rocq-elpi,
   version ? null,
 }:
 
@@ -25,7 +26,10 @@ mkCoqDerivation {
   };
   releaseRev = v: "v${v}";
 
-  propagatedBuildInputs = [ stdlib ];
+  propagatedBuildInputs = [
+    stdlib
+    rocq-elpi
+  ];
 
   mlPlugin = true;
 
