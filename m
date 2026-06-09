From: =?utf-8?q?Bruno_Adel=C3=A9?= <brunoadele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] nixos/facter: skip hostPlatform when the option is read-only v4
Date: Tue, 09 Jun 2026 16:49:42 +0000
Message-ID: <530006.patch.c548e451a99e@nixpkgs.nixlore.dev>
In-Reply-To: <530006@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006/commits/c548e451a99e85c339f3ec98e7b6d8f6360ebe76
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/system.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
index 63aeea65308a..c993da6a4eed 100644
--- a/nixos/modules/hardware/facter/system.nix
+++ b/nixos/modules/hardware/facter/system.nix
@@ -1,3 +1,4 @@
+# nixos/modules/hardware/facter/system.nix
 {
   config,
   options,
@@ -12,7 +13,7 @@
         detectedSystem != null
         && !config.boot.isContainer
         && !options.nixpkgs.pkgs.isDefined
-        && !(options.nixpkgs.hostPlatform.readOnly or false);
+        && !options.nixpkgs.hostPlatform.isDefined;
     in
     lib.mkIf canSetHostPlatform {
       nixpkgs.hostPlatform = lib.mkDefault detectedSystem;
