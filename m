From: "frske" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/slskd: escape spaces in shares.directories
Date: Mon, 07 Dec 2026 21:21:02 +0000
Message-ID: <598935.patch.01bd01ba2fa1@nixpkgs.nixlore.dev>
In-Reply-To: <598935@nixpkgs.nixlore.dev>
References: <598935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598935/commits/01bd01ba2fa103d45d7b9e308d5f4621424037a0
X-GitHub-Login: frske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spaces in shared directories were not escaped correctly, leading to
failure to start the service.
---
 nixos/modules/services/web-apps/slskd.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index 3a82af155d52..80bee5f3b992 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -2,6 +2,7 @@
   lib,
   pkgs,
   config,
+  utils,
   ...
 }:
 
@@ -306,7 +307,7 @@ in
           ExecStart = "${cfg.package}/bin/slskd --app-dir /var/lib/slskd --config ${configurationYaml}";
           Restart = "on-failure";
           ReadOnlyPaths = map (
-            d: builtins.elemAt (builtins.split "[^/]*(/.+)" d) 1
+            d: utils.escapeSystemdExecArg (builtins.head (builtins.match "[^/]*(/.+)" d))
           ) cfg.settings.shares.directories;
           ReadWritePaths =
             (lib.optional (cfg.settings.directories.incomplete != null) cfg.settings.directories.incomplete)
