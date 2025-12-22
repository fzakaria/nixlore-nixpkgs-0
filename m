From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] xfce.genericUpdater: Remove
Date: Mon, 22 Dec 2025 15:54:34 +0000
Message-ID: <473345.patch.c5b770587c1c@nixpkgs.nixlore.dev>
In-Reply-To: <473345@nixpkgs.nixlore.dev>
References: <473345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473345/commits/c5b770587c1c8be08930d530cad86152c4feae4b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not used at all.
---
 pkgs/desktops/xfce/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index bceed06aff11..18df33389d05 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -15,10 +15,6 @@ makeScopeWithSplicing' {
       inherit (self) callPackage;
     in
     {
-      #### NixOS support
-
-      genericUpdater = pkgs.genericUpdater;
-
       #### CORE
 
       exo = callPackage ./core/exo { };
@@ -167,6 +163,8 @@ makeScopeWithSplicing' {
 
       automakeAddFlags = throw "xfce.automakeAddFlags has been removed: this setup-hook is no longer used in Nixpkgs"; # added 2024-03-24
 
+      genericUpdater = throw "xfce.genericUpdater has been removed: use pkgs.genericUpdater directly"; # added 2025-12-22
+
       mkXfceDerivation = lib.warnOnInstantiate ''
         xfce.mkXfceDerivation has been deprecated, please use stdenv.mkDerivation
         directly. You can migrate by adding `pkg-config`, `xfce4-dev-tools`, and
