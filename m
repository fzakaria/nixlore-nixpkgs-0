From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] nixos/sshguard: remove interface/implementation comments
Date: Sat, 18 Oct 2025 17:39:53 +0000
Message-ID: <453278.patch.0f1cb70c01d3@nixpkgs.nixlore.dev>
In-Reply-To: <453278@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278/commits/0f1cb70c01d32625167ca0cfd4053a7fc5da23f1
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/sshguard.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
index 30a49b429f8c..b4351a1088d2 100644
--- a/nixos/modules/services/security/sshguard.nix
+++ b/nixos/modules/services/security/sshguard.nix
@@ -8,11 +8,7 @@ let
   cfg = config.services.sshguard;
 in
 {
-
-  ###### interface
-
   options = {
-
     services.sshguard = {
       enable = lib.mkOption {
         default = false;
@@ -99,10 +95,7 @@ in
     };
   };
 
-  ###### implementation
-
   config = lib.mkIf cfg.enable {
-
     environment.etc."sshguard.conf".text =
       let
         backend = if config.networking.nftables.enable then "sshg-fw-nft-sets" else "sshg-fw-ipset";
