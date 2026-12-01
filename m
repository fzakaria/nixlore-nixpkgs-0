From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/headplane: use string default for settings.headscale.config_path
Date: Tue, 01 Dec 2026 20:09:06 +0000
Message-ID: <596241.patch.003171739cd9@nixpkgs.nixlore.dev>
In-Reply-To: <596241@nixpkgs.nixlore.dev>
References: <596241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596241/commits/003171739cd9b0f2fac01f9bac9c9ff0e337f1e2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default was a derivation, which filterAttrsRecursive descends into
when cleaning the settings, forcing stdenv.is* and emitting a dozen
deprecation warnings. Interpolate it to a store path string instead;
the generated config is unchanged.

Assisted-by: claude-opus-5-5
(cherry picked from commit 2f691875bd44f1a90500953e4bc4e17f7a777555)
---
 nixos/modules/services/networking/headplane.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
index 90167b22cb50..0de9b56c0963 100644
--- a/nixos/modules/services/networking/headplane.nix
+++ b/nixos/modules/services/networking/headplane.nix
@@ -258,7 +258,7 @@ in
 
                 config_path = mkOption {
                   type = types.nullOr types.path;
-                  default = config.services.headscale.configFile;
+                  default = "${config.services.headscale.configFile}";
                   defaultText = lib.literalExpression "config.services.headscale.configFile";
                   description = ''
                     Path to the Headscale configuration file.
