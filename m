From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hydra: Add zstd to hydra-server's PATH
Date: Fri, 31 Jul 2026 14:41:11 +0000
Message-ID: <547786.patch.a057770de161@nixpkgs.nixlore.dev>
In-Reply-To: <547786@nixpkgs.nixlore.dev>
References: <547786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547786/commits/a057770de161b621cc4cb558504f193baaf7346b
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, if compress_build_logs_compression is set to zstd we're
getting:

```
hydra-server[3594125]: sh: line 1: zstd: command not found
```

every time someone tries to fetch log file compressed with zstd.
---
 .../services/continuous-integration/hydra/default.nix        | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 65df56ef39f1..76624d4bea7b 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -398,6 +398,11 @@ in
       wantedBy = [ "multi-user.target" ];
       requires = [ "hydra-init.service" ];
       after = [ "hydra-init.service" ];
+      path = [
+        # these are used to serve logs if they are compressed with zstd or bzip2
+        pkgs.zstd
+        pkgs.bzip2
+      ];
       environment = serverEnv // {
         HYDRA_DBI = "${serverEnv.HYDRA_DBI};application_name=hydra-server";
       };
