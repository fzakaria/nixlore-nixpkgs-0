From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/modules: fw-fanctrl use correct type in freeformType
Date: Fri, 05 Sep 2025 16:07:20 +0000
Message-ID: <440462.patch.a593032e939f@nixpkgs.nixlore.dev>
In-Reply-To: <440462@nixpkgs.nixlore.dev>
References: <440462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440462/commits/a593032e939f2a83838f4e61a0a5c850674f164e
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/fw-fanctrl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
index feb434853ead..01df7ae3fb5f 100644
--- a/nixos/modules/hardware/fw-fanctrl.nix
+++ b/nixos/modules/hardware/fw-fanctrl.nix
@@ -30,7 +30,7 @@ in
         Additional config entries for the fw-fanctrl service (documentation: <https://github.com/TamtamHero/fw-fanctrl/blob/main/doc/configuration.md>)
       '';
       type = lib.types.submodule {
-        freeformType = configFormat.type;
+        freeformType = lib.types.attrsOf configFormat.type;
         options = {
           defaultStrategy = lib.mkOption {
             type = lib.types.str;
