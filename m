From: =?utf-8?q?Bruno_Adel=C3=A9?= <brunoadele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] nixos/facter: fix hardware/facter/system.nix linting
Date: Tue, 09 Jun 2026 16:49:40 +0000
Message-ID: <530006.patch.bd3b39f99f12@nixpkgs.nixlore.dev>
In-Reply-To: <530006@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006/commits/bd3b39f99f12bd6826bbeae604f091da9a67161a
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/system.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/facter/system.nix b/nixos/modules/hardware/facter/system.nix
index f99ca9aba2e2..beeb75f61bd9 100644
--- a/nixos/modules/hardware/facter/system.nix
+++ b/nixos/modules/hardware/facter/system.nix
@@ -9,9 +9,7 @@
     let
       detectedSystem = config.hardware.facter.report.system or null;
       canSetHostPlatform =
-        detectedSystem != null
-        && !config.boot.isContainer
-        && !options.nixpkgs.pkgs.isDefined;
+        detectedSystem != null && !config.boot.isContainer && !options.nixpkgs.pkgs.isDefined;
     in
     lib.mkIf canSetHostPlatform {
       nixpkgs.hostPlatform = lib.mkDefault detectedSystem;
