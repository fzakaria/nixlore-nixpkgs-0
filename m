From: "Emi Katagiri-Simpson" <emi@alchemi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/send: Add `environmentFile` option for securely passing secrets
Date: Tue, 18 Nov 2025 19:39:08 +0000
Message-ID: <462978.patch.3a337a0a5264@nixpkgs.nixlore.dev>
In-Reply-To: <462978@nixpkgs.nixlore.dev>
References: <462978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462978/commits/3a337a0a52647f3591bde35e1f3b1a2382696784
X-GitHub-Login: alch-emi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, NixOS's module for Send (fka. Firefox Send) lacks a way to
securely configure the cloud storage backends supported upstream.  While
it is technically possible to use these backends by passing credentials
using the `environment` option, this creates a well known security risk
by exposing credentials in the Nix store.

This change adds an `environmentFile` option, which accepts a path that
is subsequently passed to the `serviceConfig.EnvironmentFile` systemd
setting, thereby allowing users to use agenix or other secure secret
passing schemes of their chosing.

Module maintainer: @moraxyc (hi again!)
---
 nixos/modules/services/web-servers/send.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/services/web-servers/send.nix b/nixos/modules/services/web-servers/send.nix
index a80cd15644f6..7b037ae11c92 100644
--- a/nixos/modules/services/web-servers/send.nix
+++ b/nixos/modules/services/web-servers/send.nix
@@ -46,6 +46,22 @@ in
         };
       };
 
+      environmentFile = mkOption {
+        default = null;
+        description = ''
+          Environment file (see {manpage}`systemd.exec(5)` "EnvironmentFile="
+          section for the syntax) passed to the service. This option is the
+          recommended way to pass secrets to Send.
+
+          This is especially important for users using a cloud storage backend.
+
+          A list of environment variables recognized by Send can be found here:
+          <https://github.com/timvisee/send/blob/master/docs/docker.md>
+        '';
+        example = "/run/secrets/send";
+        type = with types; nullOr path;
+      };
+
       dataDir = lib.mkOption {
         type = types.path;
         readOnly = true;
@@ -159,6 +175,7 @@ in
         LoadCredential = lib.optionalString (
           cfg.redis.passwordFile != null
         ) "redis-password:${cfg.redis.passwordFile}";
+        EnvironmentFile = cfg.environmentFile;
 
         # Hardening
         RestrictAddressFamilies = [
