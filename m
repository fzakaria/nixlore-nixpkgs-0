From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sssd: remove unnecessary capabilities
Date: Wed, 04 Mar 2026 01:45:45 +0000
Message-ID: <496438.patch.fd28b5839f55@nixpkgs.nixlore.dev>
In-Reply-To: <496438@nixpkgs.nixlore.dev>
References: <496438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496438/commits/fd28b5839f552d6ce6b45f69fd51f629f4654801
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bcadb5d44f2369a6dffa20a30750583c320512f5)
---
 nixos/modules/services/misc/sssd.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index 05351a040916..5e00bbc20d97 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -158,18 +158,9 @@ in
           NotifyAccess = "main";
           PIDFile = "/run/sssd.pid";
           CapabilityBoundingSet = [
-            "CAP_IPC_LOCK"
-            "CAP_CHOWN"
             "CAP_DAC_READ_SEARCH"
-            "CAP_KILL"
-            "CAP_NET_ADMIN"
-            "CAP_SYS_NICE"
-            "CAP_FOWNER"
             "CAP_SETGID"
             "CAP_SETUID"
-            "CAP_SYS_ADMIN"
-            "CAP_SYS_RESOURCE"
-            "CAP_BLOCK_SUSPEND"
           ];
           Restart = "on-abnormal";
           StateDirectory = baseNameOf dataDir;
