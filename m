From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/dovecot: remove option for unit name introspection
Date: Sat, 13 Dec 2025 15:31:16 +0000
Message-ID: <470461.patch.065b90ec5d70@nixpkgs.nixlore.dev>
In-Reply-To: <470461@nixpkgs.nixlore.dev>
References: <470461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470461/commits/065b90ec5d70a6a4e9d198a238ec9f743f6f8d21
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was required for downstream projects during the 25.11 development
period and can now safely be retired.
---
 nixos/modules/services/mail/dovecot.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 80397c9fd23c..fd6972283884 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -295,20 +295,6 @@ in
 
     enableLmtp = mkEnableOption "starting the LMTP listener (when Dovecot is enabled)";
 
-    hasNewUnitName = mkOption {
-      type = types.bool;
-      default = true;
-      readOnly = true;
-      internal = true;
-      description = ''
-        Inspectable option to confirm that the dovecot module uses the new
-        `dovecot.service` name, instead of `dovecot2.service`.
-
-        This is a helper added for the nixos-mailserver project and can be
-        removed after branching off nixos-25.11.
-      '';
-    };
-
     protocols = mkOption {
       type = types.listOf types.str;
       default = [ ];
