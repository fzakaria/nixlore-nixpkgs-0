From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/75] nixos/frigate: elem x [null] -> != null
Date: Mon, 22 Sep 2025 23:31:18 +0000
Message-ID: <445357.patch.1003025f2e99@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/1003025f2e99a966f125c873c06f73cd67d671df
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 5d8d92b5cae8..757da6784d27 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -29,7 +29,7 @@ let
 
   format = pkgs.formats.yaml { };
 
-  filteredConfig = converge (filterAttrsRecursive (_: v: !elem v [ null ])) cfg.settings;
+  filteredConfig = converge (filterAttrsRecursive (_: v: v != null)) cfg.settings;
 
   configFileUnchecked = format.generate "frigate.yaml" filteredConfig;
   configFileChecked =
