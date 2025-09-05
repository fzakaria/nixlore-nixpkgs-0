From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/modules: meshcentral use correct type in freeformType
Date: Fri, 05 Sep 2025 16:07:23 +0000
Message-ID: <440462.patch.30b647732cc3@nixpkgs.nixlore.dev>
In-Reply-To: <440462@nixpkgs.nixlore.dev>
References: <440462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440462/commits/30b647732cc37e71ae9657b7b0e8baafe74653e1
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/admin/meshcentral.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/admin/meshcentral.nix b/nixos/modules/services/admin/meshcentral.nix
index 6d8be447645d..f736429fd234 100644
--- a/nixos/modules/services/admin/meshcentral.nix
+++ b/nixos/modules/services/admin/meshcentral.nix
@@ -24,7 +24,7 @@ with lib;
         - [Old homepage with documentation link](https://www.meshcommander.com/meshcentral2)
       '';
       type = types.submodule {
-        freeformType = configFormat.type;
+        freeformType = attrsOf configFormat.type;
       };
       example = {
         settings = {
