From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hickory-dns: validate config
Date: Mon, 05 Oct 2026 13:40:47 +0000
Message-ID: <570516.patch.70faf15cff65@nixpkgs.nixlore.dev>
In-Reply-To: <570516@nixpkgs.nixlore.dev>
References: <570516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570516/commits/70faf15cff6545fedd8e1eb52374f7bfeddf9775
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of waiting for the service to restart.
Disabled by default to avoid breaking existing configs.
---
 .../services/networking/hickory-dns.nix       | 22 ++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/hickory-dns.nix b/nixos/modules/services/networking/hickory-dns.nix
index 3763aff89a7d..67be85bf994a 100644
--- a/nixos/modules/services/networking/hickory-dns.nix
+++ b/nixos/modules/services/networking/hickory-dns.nix
@@ -93,6 +93,14 @@ in
           If neither `quiet` nor `debug` are enabled, logging defaults to the INFO level.
         '';
       };
+      validateConfig = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to validate the generated configuration with hickory-dns at build time.
+          Disable this if the configuration references files unavailable during the build.
+        '';
+      };
       configFile = mkOption {
         type = types.path;
         default = toml.generate "hickory-dns.toml" (
@@ -172,11 +180,23 @@ in
       serviceConfig = {
         ExecStart =
           let
+            configFile =
+              if cfg.validateConfig then
+                cfg.configFile.overrideAttrs (old: {
+                  buildCommand = old.buildCommand + ''
+                    export SSL_CERT_FILE
+                    SSL_CERT_FILE="${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
+                    ${lib.getExe cfg.package} --validate --config "$out"
+                  '';
+                })
+              else
+                cfg.configFile;
+
             flags = (lib.optional cfg.debug "--debug") ++ (lib.optional cfg.quiet "--quiet");
             flagsStr = builtins.concatStringsSep " " flags;
           in
           ''
-            ${lib.getExe cfg.package} --config ${cfg.configFile} ${flagsStr}
+            ${lib.getExe cfg.package} --config ${configFile} ${flagsStr}
           '';
         Type = "simple";
         Restart = "on-failure";
