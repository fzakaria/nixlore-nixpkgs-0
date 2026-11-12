From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dnscrypt-proxy: avoid using passAsFile
Date: Thu, 12 Nov 2026 11:24:12 +0000
Message-ID: <587143.patch.6726f1bffc31@nixpkgs.nixlore.dev>
In-Reply-To: <587143@nixpkgs.nixlore.dev>
References: <587143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587143/commits/6726f1bffc3141316171469488f4dca4fefd90c9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

passAsFile no longer works when structuredAttrs are enabled; prepare for this.
---
 nixos/modules/services/networking/dnscrypt-proxy.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/dnscrypt-proxy.nix b/nixos/modules/services/networking/dnscrypt-proxy.nix
index 202eac103a9b..4e551913e42f 100644
--- a/nixos/modules/services/networking/dnscrypt-proxy.nix
+++ b/nixos/modules/services/networking/dnscrypt-proxy.nix
@@ -9,6 +9,7 @@ let
 
   cfg = config.services.dnscrypt-proxy;
   settingsFormat = pkgs.formats.toml { };
+  jsonFormat = pkgs.formats.json { };
 
 in
 
@@ -61,8 +62,7 @@ in
       default =
         pkgs.runCommand "dnscrypt-proxy.toml"
           {
-            json = builtins.toJSON cfg.settings;
-            passAsFile = [ "json" ];
+            jsonPath = jsonFormat.generate "settings.json" cfg.settings;
           }
           ''
             ${
