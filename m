From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sssd: remove unnecessary capabilities
Date: Mon, 12 Jan 2026 09:31:34 +0000
Message-ID: <479292.patch.bcadb5d44f23@nixpkgs.nixlore.dev>
In-Reply-To: <479292@nixpkgs.nixlore.dev>
References: <479292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479292/commits/bcadb5d44f2369a6dffa20a30750583c320512f5
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
