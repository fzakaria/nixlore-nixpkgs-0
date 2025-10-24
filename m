From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rtkit: fix hardening
Date: Fri, 24 Oct 2025 05:25:34 +0000
Message-ID: <455128.patch.2e9d838795ed@nixpkgs.nixlore.dev>
In-Reply-To: <455128@nixpkgs.nixlore.dev>
References: <455128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455128/commits/2e9d838795edcec2b79dda0284acf27ee34b1ecc
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/rtkit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/rtkit.nix b/nixos/modules/security/rtkit.nix
index d7c6df17f03b..f2cd256468da 100644
--- a/nixos/modules/security/rtkit.nix
+++ b/nixos/modules/security/rtkit.nix
@@ -64,7 +64,7 @@ in
         ];
 
         # Needs to verify the user of the processes.
-        PrivateUsers = "full";
+        PrivateUsers = false;
         # Needs to access other processes to modify their scheduling modes.
         ProcSubset = "all";
         ProtectProc = "default";
