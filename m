From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia: fix videoAcceleration option description
Date: Mon, 06 Apr 2026 03:54:31 +0000
Message-ID: <507166.patch.156e6799b495@nixpkgs.nixlore.dev>
In-Reply-To: <507166@nixpkgs.nixlore.dev>
References: <507166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507166/commits/156e6799b49533a560167d16b1d493e176afb12f
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 7d0a53370008..d8c42c128438 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -329,13 +329,9 @@ in
           '';
         };
 
-      videoAcceleration =
-        (lib.mkEnableOption ''
-          Whether video acceleration (VA-API) should be enabled.
-        '')
-        // {
-          default = true;
-        };
+      videoAcceleration = lib.mkEnableOption "video acceleration (VA-API)" // {
+        default = true;
+      };
     };
   };
 
