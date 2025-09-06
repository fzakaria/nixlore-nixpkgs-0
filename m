From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/uptimed: enable `sd_notify`
Date: Sat, 06 Sep 2025 11:34:30 +0000
Message-ID: <440650.patch.9dfbb14fad3a@nixpkgs.nixlore.dev>
In-Reply-To: <440650@nixpkgs.nixlore.dev>
References: <440650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440650/commits/9dfbb14fad3adfd228bf316c96215718f8d539d7
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/uptimed.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/system/uptimed.nix b/nixos/modules/services/system/uptimed.nix
index faa949c3089b..918e8e51ca79 100644
--- a/nixos/modules/services/system/uptimed.nix
+++ b/nixos/modules/services/system/uptimed.nix
@@ -40,6 +40,7 @@ in
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = {
+        Type = "notify";
         Restart = "on-failure";
         User = "uptimed";
         Nice = 19;
