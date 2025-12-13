From: "Dan Callaghan" <djc@djc.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/sssd: remove --uid and --gid options for sssd-kcm
Date: Sat, 13 Dec 2025 02:52:52 +0000
Message-ID: <470331.patch.8e90b1032c2a@nixpkgs.nixlore.dev>
In-Reply-To: <470331@nixpkgs.nixlore.dev>
References: <470331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470331/commits/8e90b1032c2a67b868b3ad117172d5c12e344c75
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The --uid and --gid command line options were removed from sssd-kcm in
2.10.0:
https://sssd.io/release-notes/sssd-2.10.0.html
https://github.com/SSSD/sssd/commit/dd7aaaf2fb41f283b20c3a1a86990367f6141360

Fixes #470330.
---
 nixos/modules/services/misc/sssd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index 05351a040916..d069978c26dd 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -209,7 +209,7 @@ in
         requires = [ "sssd-kcm.socket" ];
         serviceConfig = {
           ExecStartPre = "-${pkgs.sssd}/bin/sssd --genconf-section=kcm";
-          ExecStart = "${pkgs.sssd}/libexec/sssd/sssd_kcm --uid 0 --gid 0";
+          ExecStart = "${pkgs.sssd}/libexec/sssd/sssd_kcm";
           CapabilityBoundingSet = [
             "CAP_IPC_LOCK"
             "CAP_CHOWN"
