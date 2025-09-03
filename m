From: "Klaus Frank" <2544867+agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Refactor config merging in aria2.nix
Date: Wed, 03 Sep 2025 00:05:23 +0000
Message-ID: <439746.patch.f338ef4003bd@nixpkgs.nixlore.dev>
In-Reply-To: <439746@nixpkgs.nixlore.dev>
References: <439746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439746/commits/f338ef4003bdeb0f216548eff84b2d2ca19ba48f
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/aria2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
index 508fedefcc4d..8c627b85f951 100644
--- a/nixos/modules/services/networking/aria2.nix
+++ b/nixos/modules/services/networking/aria2.nix
@@ -179,7 +179,7 @@ in
     };
   };
 
-  config = mkMerge [
+  config = lib.mkMerge [
     ({
       # Need to open ports for proper functioning
       # Note: As we do not have a dedicated programs.aria2.openPorts, people may use services.aria2.openPorts even when !cfg.enable,
