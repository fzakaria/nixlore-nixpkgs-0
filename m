From: =?utf-8?q?Bruno_Adel=C3=A9?= <brunoadele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] nixos/facter: skip hostPlatform when the option is read-only v3
Date: Tue, 09 Jun 2026 16:49:41 +0000
Message-ID: <530006.patch.5cee79596227@nixpkgs.nixlore.dev>
In-Reply-To: <530006@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006/commits/5cee79596227442dbec0b2ea60ed8e5db9c48db2
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/system.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
index beeb75f61bd9..63aeea65308a 100644
--- a/nixos/modules/hardware/facter/system.nix
+++ b/nixos/modules/hardware/facter/system.nix
@@ -9,7 +9,10 @@
     let
       detectedSystem = config.hardware.facter.report.system or null;
       canSetHostPlatform =
-        detectedSystem != null && !config.boot.isContainer && !options.nixpkgs.pkgs.isDefined;
+        detectedSystem != null
+        && !config.boot.isContainer
+        && !options.nixpkgs.pkgs.isDefined
+        && !(options.nixpkgs.hostPlatform.readOnly or false);
     in
     lib.mkIf canSetHostPlatform {
       nixpkgs.hostPlatform = lib.mkDefault detectedSystem;
