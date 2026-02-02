From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xserver: use the requested drivers
Date: Mon, 02 Feb 2026 00:28:35 +0000
Message-ID: <486107.patch.05c8c3d7ebca@nixpkgs.nixlore.dev>
In-Reply-To: <486107@nixpkgs.nixlore.dev>
References: <486107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486107/commits/05c8c3d7ebcabab5a19908ab78d9e781e3e1e94d
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a regression introduced in #482828.

The previous logic was repeatedly looking for a driver named "name" (the
literal identifier), instead of the actual driver.
---
 nixos/modules/services/x11/xserver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index f04ad6e393ed..d04d02660528 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -832,7 +832,7 @@ in
     # FIXME: somehow check for unknown driver names.
     services.xserver.drivers = flip concatMap cfg.videoDrivers (
       name:
-      lib.optional (videoDrivers ? name) (
+      lib.optional (videoDrivers ? ${name}) (
         {
           inherit name;
           modules = [ ];
