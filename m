From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/fuse: disable by default
Date: Sat, 06 Jun 2026 08:32:02 +0000
Message-ID: <528369.rc3366992503@nixpkgs.nixlore.dev>
In-Reply-To: <528369.patch.bd44b6318872@nixpkgs.nixlore.dev>
References: <528369@nixpkgs.nixlore.dev> <528369.patch.bd44b6318872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528369#discussion_r3366992503
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
> @@ -332,8 +332,9 @@ in
> [...]
>      boot.kernel.sysctl."net.core.wmem_max" = lib.mkDefault 7500000;
>  
> -    programs.fuse = lib.mkIf (cfg.autoMount && cfg.settings.Mounts.FuseAllowOther) {
> -      userAllowOther = true;
> +    programs.fuse = {
> +      enable = cfg.autoMount;
> +      userAllowOther = cfg.settings.Mounts.fuseAllowOther;
>      };

I don't think this is the right way to do this either. If the user sets `services.kubo.autoMount` to `false` (or leaves it at the default), then `programs.fuse.enable` is set to `false`, while the user may want to enable fuse.
Does the following work instead?
```diff
--- a/nixos/modules/services/network-filesystems/kubo.nix
+++ b/nixos/modules/services/network-filesystems/kubo.nix
@@ -332,9 +332,14 @@ in
     boot.kernel.sysctl."net.core.rmem_max" = lib.mkDefault 7500000;
     boot.kernel.sysctl."net.core.wmem_max" = lib.mkDefault 7500000;
 
-    programs.fuse = lib.mkIf (cfg.autoMount && cfg.settings.Mounts.FuseAllowOther) {
-      userAllowOther = true;
-    };
+    programs.fuse = lib.mkMerge [
+      (lib.mkIf cfg.autoMount {
+        enable = true;
+      })
+      (lib.mkIf (cfg.autoMount && cfg.settings.Mounts.FuseAllowOther) {
+        userAllowOther = true;
+      })
+    ];
 
     users.users = lib.mkIf (cfg.user == "ipfs") {
       ipfs = {
```
