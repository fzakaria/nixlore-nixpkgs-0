From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coqPackages: drop rocqPackages sub-attribute
Date: Fri, 11 Sep 2026 14:35:44 +0000
Message-ID: <562312.patch.d376b5b07467@nixpkgs.nixlore.dev>
In-Reply-To: <562312@nixpkgs.nixlore.dev>
References: <562312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562312/commits/d376b5b0746779ff3d59186347e4840378b3f90b
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Copilot with Kimi K2.7 Code + Claude Opus 5.5
---
 pkgs/top-level/coq-packages.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 5bf2eb0ca15c..f835114cf3e7 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -27,13 +27,10 @@ let
   mkCoqPackages' =
     self: coq:
     let
-      callPackage = self.callPackage;
-      rocqPackages = self // {
-        recurseForDerivations = false;
-      };
+      callPackage = self.newScope { rocqPackages = self; };
     in
     {
-      inherit rocqPackages lib;
+      inherit lib;
 
       metaFetch = import ../build-support/rocq/meta-fetch/default.nix {
         inherit
