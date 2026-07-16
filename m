From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.stalmarck-tactic: enable compilation on master
Date: Thu, 16 Jul 2026 14:00:57 +0000
Message-ID: <542593.patch.13484259fde9@nixpkgs.nixlore.dev>
In-Reply-To: <542593@nixpkgs.nixlore.dev>
References: <542593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542593/commits/13484259fde9e9fb743cdbdce584505a58332122
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/stalmarck/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/stalmarck/default.nix b/pkgs/development/coq-modules/stalmarck/default.nix
index 50eea900a422..3f9a243f8eec 100644
--- a/pkgs/development/coq-modules/stalmarck/default.nix
+++ b/pkgs/development/coq-modules/stalmarck/default.nix
@@ -38,8 +38,11 @@ let
           "Coq tactic and verified tool for proving tautologies using Stålmarck's algorithm"
         else
           "A two-level approach to prove tautologies using Stålmarck's algorithm in Coq.";
+      duneOverride = lib.optionalAttrs (version == "8.20.0" || defaultVersion == "8.20.0") {
+        dune = dune.override { version = "3.21.1"; };
+      };
     in
-    mkRocqDerivation.override { dune = dune.override { version = "3.21.1"; }; } {
+    mkRocqDerivation.override duneOverride {
       useCoq = true;
       namePrefix = [ "coq" ];
       inherit
