From: "John Soo" <johh.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/56] nixos/sssd: assert that nscd is enabled
Date: Tue, 22 Jul 2025 00:23:35 +0000
Message-ID: <427276.patch.243cf4a05375@nixpkgs.nixlore.dev>
In-Reply-To: <427276@nixpkgs.nixlore.dev>
References: <427276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427276/commits/243cf4a05375a94d5d4b07dc64337cde150006bf
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the configuration assumes nscd.conf exists and nss is configured
---
 nixos/modules/services/misc/sssd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index babc76621a0f..7ec753ea791f 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -82,6 +82,10 @@ in
   };
   config = lib.mkMerge [
     (lib.mkIf cfg.enable {
+      assertions = [{
+        assertion = nscd.enable;
+        message = "sssd currently relies on nscd";
+      }];
       # For `sssctl` to work.
       environment.etc."sssd/sssd.conf".source = settingsFile;
       environment.etc."sssd/conf.d".source = "${dataDir}/conf.d";
