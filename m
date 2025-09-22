From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/75] nixos/home-assistant: elem x [null] -> != null
Date: Mon, 22 Sep 2025 23:31:19 +0000
Message-ID: <445357.patch.ecbc49395191@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/ecbc493951918bc77de3c21a6e6173471384517d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/home-assistant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index dc1900f52c1e..43719427d897 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -69,7 +69,7 @@ let
 
   # Filter null values from the configuration, so that we can still advertise
   # optional options in the config attribute.
-  filteredConfig = converge (filterAttrsRecursive (_: v: !elem v [ null ])) (
+  filteredConfig = converge (filterAttrsRecursive (_: v: v != null)) (
     recursiveUpdate customLovelaceModulesResources (cfg.config or { })
   );
   configFile = renderYAMLFile "configuration.yaml" filteredConfig;
