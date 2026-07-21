From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Tue, 21 Jul 2026 10:27:12 +0000
Message-ID: <541027.rc3621326079@nixpkgs.nixlore.dev>
In-Reply-To: <541027.rc3595495535@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev> <541027.rc3595495535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#discussion_r3621326079
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -130,6 +139,11 @@ in
>          Restart = "on-failure";
>          RestartSec = 3;
>  
> +        CacheDirectory = if cfg.useLlamaCppCacheDir then "llama-cpp" else "llama-swap";
> +        Environment = [
> +          "LLAMA_CACHE=/var/cache/${config.systemd.services.llama-swap.serviceConfig.CacheDirectory}"
> +        ];
> +

Sorry for the delay. Yeah with setting the env var in the `Environment` list it takes priority or is harder to replace.
Diff suggestion below:

https://github.com/user-attachments/assets/29ba23c3-775c-4476-94f6-0417910d7e5e
```nix
{ pkgs, ... }:

{
  environment.variables.LLAMA_CACHE = "/bob/swag";
  systemd.services.llama-swap.environment.LLAMA_CACHE = "/bob/swag";
  services.llama-swap = {
    enable = true;
    listenAddress = "0.0.0.0";

    settings = {
      models.print-bob = {
        cmd = ''
          ${pkgs.bash}/bin/bash -c '
            while true; do
              echo "echoing stuff - $LLAMA_CACHE"
              sleep 1
            done
          ' ''${PORT}
        '';

        # The process never becomes "healthy", so skip readiness checks.
        checkEndpoint = "none";
      };
    };
  };
}
```
---

Diff here:
```diff
diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
index 5bef5f42e347..431a4ea2402e 100644
--- a/nixos/modules/services/networking/llama-swap.nix
+++ b/nixos/modules/services/networking/llama-swap.nix
@@ -122,6 +122,10 @@ in
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];

+      environment = {
+        LLAMA_CACHE = lib.mkDefault "/var/cache/${config.systemd.services.llama-swap.serviceConfig.CacheDirectory}";
+      };
+
       serviceConfig = {
         Type = "exec";
         ExecStart = "${lib.getExe cfg.package} ${
@@ -144,9 +148,6 @@ in
             config.systemd.services.llama-cpp.serviceConfig.CacheDirectory
           else
             "llama-swap";
-        Environment = [
-          "LLAMA_CACHE=/var/cache/${config.systemd.services.llama-swap.serviceConfig.CacheDirectory}"
-        ];

         # for GPU acceleration
         PrivateDevices = false;
```
Result:

https://github.com/user-attachments/assets/2fac5188-cbe7-4243-997f-f363e92bdc89

and with no changes

https://github.com/user-attachments/assets/70e48322-012c-4afb-ab35-795915e5bb24
