From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-required-mounts: Fix eval test
Date: Wed, 02 Sep 2026 11:10:25 +0000
Message-ID: <559103.patch.c97601c2def6@nixpkgs.nixlore.dev>
In-Reply-To: <559103@nixpkgs.nixlore.dev>
References: <559103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559103/commits/c97601c2def6ca8c1633d7f0e18ab598e10c7661
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this I'm getting an error:

error: The option `fileSystems."/".fsType' was accessed but has no value defined. Try setting the option.
(cherry picked from commit 1e19ae474202ba16f3252664fb4f681e7e29de5e)
---
 pkgs/by-name/ni/nix-required-mounts/eval-test.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nix-required-mounts/eval-test.nix b/pkgs/by-name/ni/nix-required-mounts/eval-test.nix
index 81f1a4f8ca84..7ce3268d57d1 100644
--- a/pkgs/by-name/ni/nix-required-mounts/eval-test.nix
+++ b/pkgs/by-name/ni/nix-required-mounts/eval-test.nix
@@ -11,6 +11,7 @@ let
       presets.nvidia-gpu.enable = true;
     };
     fileSystems."/".device = "/dev/null";
+    fileSystems."/".fsType = "none";
     boot.loader.grub.enable = false;
     system.stateVersion = lib.trivial.release;
   };
