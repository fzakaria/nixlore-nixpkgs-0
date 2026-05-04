From: =?utf-8?q?Nicolas_M=C3=A9meint?= <git@nicomem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cloudflare-ddns: Support API token files containing only the token
Date: Mon, 04 May 2026 21:28:26 +0000
Message-ID: <516642.patch.0a44b20d04e5@nixpkgs.nixlore.dev>
In-Reply-To: <516642@nixpkgs.nixlore.dev>
References: <516642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516642/commits/0a44b20d04e57006d6976bdf5e0a4ef80d26fb64
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  1 +
 .../services/networking/cloudflare-ddns.nix   | 28 +++++++++++++++++--
 2 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 65128c34c63e..f7e2e23a10b4 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -429,6 +429,7 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 - `services.slurm` now supports slurmrestd usage through the `services.slurm.rest` NixOS options.
 
 - `services.cloudflare-ddns` has been security hardened with additional sandboxing restrictions.
+  Also, a new option `apiTokenFile` can be set instead of `credentialsFile` to support files containing only the token.
 
 - The `networking.firewall.logRefusedConnections` option now defaults to
   `false`.  Logging of refused or dropped incoming connections can generate a
diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
index 68f29c38f724..1cc6b1c85c69 100644
--- a/nixos/modules/services/networking/cloudflare-ddns.nix
+++ b/nixos/modules/services/networking/cloudflare-ddns.nix
@@ -17,13 +17,29 @@ in
     package = lib.mkPackageOption pkgs "cloudflare-ddns" { };
 
     credentialsFile = lib.mkOption {
-      type = lib.types.path;
+      type = lib.types.nullOr lib.types.path;
       description = ''
         Path to a file containing the Cloudflare API authentication token.
         The file content should be in the format `CLOUDFLARE_API_TOKEN=YOUR_SECRET_TOKEN`.
         The file does not need to be readable by the service user.
         Ensure permissions are secure (e.g., `0400` or `0440`) and ownership is appropriate (e.g., owned by root).
+
+        Either this option or [](#opt-services.cloudflare-ddns.apiTokenFile) must be set.
       '';
+      default = null;
+      example = "/run/secrets/cloudflare-ddns-token";
+    };
+    apiTokenFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      description = ''
+        Path to a file containing the Cloudflare API authentication token.
+        The file must only contain the token: `YOUR_SECRET_TOKEN`.
+        The file does not need to be readable by the service user.
+        Ensure permissions are secure (e.g., `0400` or `0440`) and ownership is appropriate (e.g., owned by root).
+
+        Either this option or [](#opt-services.cloudflare-ddns.credentialsFile) must be set.
+      '';
+      default = null;
       example = "/run/secrets/cloudflare-ddns-token";
     };
 
@@ -233,6 +249,10 @@ in
         assertion = cfg.provider.ipv4 != "none" || cfg.provider.ipv6 != "none";
         message = "services.cloudflare-ddns requires at least one provider (ipv4 or ipv6) to be enabled (not 'none')";
       }
+      {
+        assertion = cfg.credentialsFile != null || cfg.apiTokenFile != null;
+        message = "services.cloudflare-ddns requires either credentialsFile or apiTokenFile to be set";
+      }
     ];
 
     systemd.services.cloudflare-ddns = {
@@ -242,6 +262,8 @@ in
       wants = [ "network-online.target" ];
 
       environment = lib.filterAttrs (_: value: value != "") {
+        CLOUDFLARE_API_TOKEN_FILE = lib.mkIf (cfg.apiTokenFile != null) "%d/apiTokenFile";
+
         DOMAINS = formatList cfg.domains;
         IP4_DOMAINS = lib.optionalString (cfg.ip4Domains != null) (formatList cfg.ip4Domains);
         IP6_DOMAINS = lib.optionalString (cfg.ip6Domains != null) (formatList cfg.ip6Domains);
@@ -274,8 +296,8 @@ in
         User = cfg.user;
         Group = cfg.group;
 
-        EnvironmentFile = cfg.credentialsFile;
-
+        EnvironmentFile = lib.optional (cfg.credentialsFile != null) cfg.credentialsFile;
+        LoadCredential = lib.optional (cfg.apiTokenFile != null) "apiTokenFile:${cfg.apiTokenFile}";
 
         ExecStart = lib.getExe cfg.package;
 
