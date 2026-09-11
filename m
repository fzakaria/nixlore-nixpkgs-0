From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocqPackages: drop rocqPackages sub-attribute
Date: Fri, 11 Sep 2026 14:35:45 +0000
Message-ID: <562312.patch.dd9bc6630f1b@nixpkgs.nixlore.dev>
In-Reply-To: <562312@nixpkgs.nixlore.dev>
References: <562312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562312/commits/dd9bc6630f1b9d75dd47307e818fa94da7d7fb49
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Copilot with Kimi K2.7 Code + Claude Opus 5.5
---
 pkgs/top-level/rocq-packages.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 8a8fd3fcaf55..748d7964612f 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -18,14 +18,10 @@ let
   mkRocqPackages' =
     self: rocq-core:
     let
-      callPackage = self.callPackage;
+      callPackage = self.newScope { rocqPackages = self; };
     in
     {
       inherit lib;
-      rocqPackages = self // {
-        __attrsFailEvaluation = true;
-        recurseForDerivations = false;
-      };
 
       metaFetch = import ../build-support/rocq/meta-fetch/default.nix {
         inherit
