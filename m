From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/autosuspend: add iputils Ping check dependency
Date: Sun, 15 Feb 2026 22:58:23 +0000
Message-ID: <490855.patch.7521b2779bc0@nixpkgs.nixlore.dev>
In-Reply-To: <490855@nixpkgs.nixlore.dev>
References: <490855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490855/commits/7521b2779bc0891cc7ebf95ce2ee80499777c538
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing `iputils` dependency for the Ping check.
---
 nixos/modules/services/misc/autosuspend.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
index 3ca2794892b8..c5e61ad57bbf 100644
--- a/nixos/modules/services/misc/autosuspend.nix
+++ b/nixos/modules/services/misc/autosuspend.nix
@@ -37,6 +37,7 @@ let
 
   # Dependencies needed by specific checks
   dependenciesForChecks = {
+    "Ping" = [ pkgs.iputils ];
     "Smb" = pkgs.samba;
     "XIdleTime" = [
       pkgs.xprintidle
