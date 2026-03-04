From: "Dan Callaghan" <djc@djc.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/sssd: remove --genconf-section for sssd-kcm
Date: Wed, 04 Mar 2026 01:45:43 +0000
Message-ID: <496437.patch.d50fb5940bbf@nixpkgs.nixlore.dev>
In-Reply-To: <496437@nixpkgs.nixlore.dev>
References: <496437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496437/commits/d50fb5940bbf178df472512679db5de6e50289e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The --genconf-section option was removed from sssd in 2.10.0:
https://sssd.io/release-notes/sssd-2.10.0.html
https://github.com/SSSD/sssd/commit/0485342f73ef839c2007e7118c222e02b9804369

(cherry picked from commit 24d631ea574a58fc844fb235044e5f32909530d2)
---
 nixos/modules/services/misc/sssd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index d069978c26dd..4658f01ff5ac 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -208,7 +208,6 @@ in
         description = "SSSD Kerberos Cache Manager";
         requires = [ "sssd-kcm.socket" ];
         serviceConfig = {
-          ExecStartPre = "-${pkgs.sssd}/bin/sssd --genconf-section=kcm";
           ExecStart = "${pkgs.sssd}/libexec/sssd/sssd_kcm";
           CapabilityBoundingSet = [
             "CAP_IPC_LOCK"
