From: "misumisumi" <s.kobayashi@misumi-sumi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xserver: fix eval of services.xserver.drivers
Date: Mon, 02 Feb 2026 04:06:50 +0000
Message-ID: <486157.patch.767c25c19156@nixpkgs.nixlore.dev>
In-Reply-To: <486157@nixpkgs.nixlore.dev>
References: <486157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486157/commits/767c25c191566ec162f61f211a95d8b3d3c5a656
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index f04ad6e393ed..99bf4a59e246 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -832,7 +832,7 @@ in
     # FIXME: somehow check for unknown driver names.
     services.xserver.drivers = flip concatMap cfg.videoDrivers (
       name:
-      lib.optional (videoDrivers ? name) (
+      lib.optional (hasAttr name videoDrivers) (
         {
           inherit name;
           modules = [ ];
