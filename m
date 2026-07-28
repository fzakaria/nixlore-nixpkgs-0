From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/resolved: filter null values from config
Date: Tue, 28 Jul 2026 19:31:54 +0000
Message-ID: <546801.patch.61e5a270cad3@nixpkgs.nixlore.dev>
In-Reply-To: <546801@nixpkgs.nixlore.dev>
References: <546801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546801/commits/61e5a270cad395975a9d3234aa2b29dbee76b97e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is valid scenarios to NOT have certain keys in /etc/resolved.conf, e.g. WSL mDNS.
This was reported in https://github.com/NixOS/nixpkgs/pull/535649#issuecomment-5103574775.
Empty configs can still be achieved passing an empty list (`[]`) or empty string (`""`),
while passing `null` will now remove the key from the config file.
---
 nixos/modules/system/boot/resolved.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 966ddd396e11..b6ee65c56676 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -46,7 +46,7 @@ let
         concatStringsSep " " value
       else
         value
-    ) settings;
+    ) (lib.filterAttrs (key: value: value != null) settings);
 
   resolvedConf = settingsToSections { Resolve = transformSettings cfg.settings.Resolve; };
 in
