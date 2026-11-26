From: "Robin Rittsteiger" <robinrittsteiger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nixos/versitygw: document SOPS credentials
Date: Thu, 26 Nov 2026 21:53:58 +0000
Message-ID: <593874.patch.ff2515f2e0f6@nixpkgs.nixlore.dev>
In-Reply-To: <593874@nixpkgs.nixlore.dev>
References: <593874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593874/commits/ff2515f2e0f62bd61c39babbea507e3a71b09d55
X-GitHub-Login: rrittste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi 1.5.2 (openai-codex/gpt-6.1-terra)
---
 .../modules/services/web-servers/versitygw.md | 32 +++++++++++++++++--
 1 file changed, 29 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-servers/versitygw.md b/nixos/modules/services/web-servers/versitygw.md
index 9c170794f63c..c17b15f86df1 100644
--- a/nixos/modules/services/web-servers/versitygw.md
+++ b/nixos/modules/services/web-servers/versitygw.md
@@ -14,9 +14,35 @@ through an S3-compatible API. It requires a filesystem with extended attributes.
 }
 ```
 
-Provision `environmentFile` at runtime with `ROOT_ACCESS_KEY` and
-`ROOT_SECRET_KEY`. Do not use `pkgs.writeText` or a Nix path literal for real
-credentials: those put secrets in the world-readable Nix store.
+Provision [](#opt-services.versitygw.environmentFile) at runtime with
+`ROOT_ACCESS_KEY` and `ROOT_SECRET_KEY`. Do not put credentials in
+[](#opt-services.versitygw.settings): its values become part of the
+world-readable Nix store, and the module rejects root credential keys there.
+Likewise, do not use `pkgs.writeText` or a Nix path literal for real credentials.
+
+For example, with [sops-nix](https://github.com/Mic92/sops-nix) already
+configured and secrets `versitygw_access_key` and `versitygw_secret_key`
+declared, a template can produce the environment file at activation:
+
+```nix
+{ config, ... }:
+{
+  sops.templates."versitygw.env" = {
+    restartUnits = [ "versitygw.service" ];
+    content = ''
+      ROOT_ACCESS_KEY=${config.sops.placeholder.versitygw_access_key}
+      ROOT_SECRET_KEY=${config.sops.placeholder.versitygw_secret_key}
+    '';
+  };
+  services.versitygw.environmentFile = config.sops.templates."versitygw.env".path;
+}
+```
+
+The template placeholders are replaced in the rendered file, not in arbitrary
+NixOS options such as `settings`. The example assumes secret values are valid
+unquoted systemd environment-file values; values containing special characters
+must be encoded according to the `EnvironmentFile=` syntax. Restrict access to
+the rendered file: the service receives these credentials at runtime.
 
 The service does not open firewall ports. Without an explicit `VGW_PORT`,
 VersityGW listens on all interfaces on port 7070. Set an appropriate bind
