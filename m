From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/xray: raise warning if .json suffix fallback is used for settingsFile
Date: Tue, 10 Nov 2026 16:39:14 +0000
Message-ID: <586236.patch.478bba0e97aa@nixpkgs.nixlore.dev>
In-Reply-To: <586236@nixpkgs.nixlore.dev>
References: <586236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586236/commits/478bba0e97aacdc44d4155ebefb0af417a94f0bd
X-GitHub-Login: yet-another-merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xray.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
index c6bcdb7f68b0..2346601364b0 100644
--- a/nixos/modules/services/networking/xray.nix
+++ b/nixos/modules/services/networking/xray.nix
@@ -31,9 +31,9 @@ with lib;
           The absolute path to the configuration file.
 
           xray selects the parser from the file extension, so files ending in
-          `.yaml`, `.yml` or `.toml` are read as YAML or TOML, and anything
-          else is read as JSON. When the file comes from a secret manager, make
-          sure the secret's path keeps the extension.
+          `.json`, `.yaml`, `.yml` or `.toml` are read as JSON, YAML or TOML
+          respectively. The fallback is JSON. When the file comes from a
+          secret manager, make sure the secret's path keeps the extension.
 
           Either `settingsFile` or `settings` must be specified.
 
@@ -89,11 +89,14 @@ with lib;
         if cfg.settingsFile == null then
           "json"
         else
-          findFirst (ext: hasSuffix ".${ext}" (toString cfg.settingsFile)) "json" [
-            "yaml"
-            "yml"
-            "toml"
-          ];
+          findFirst (ext: hasSuffix ".${ext}" (toString cfg.settingsFile))
+            (warn "Invalid file extension for Xray config file" "json")
+            [
+              "json"
+              "yaml"
+              "yml"
+              "toml"
+            ];
 
     in
     mkIf cfg.enable {
