From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 21 Oct 2025 22:20:06 +0000
Message-ID: <437073.rc2449854506@nixpkgs.nixlore.dev>
In-Reply-To: <437073.rc2446436294@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.rc2446436294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2449854506
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -4,142 +4,421 @@
> [...]
>        };
>      };
>  
> -    dynamicConfigFile = mkOption {
> -      default = null;
> -      example = literalExpression "/path/to/dynamic_config.toml";
> -      type = types.nullOr types.path;
> +    extraFiles = mkOption {

The intention behind `extraFiles` was to keep in the spirit of how the file provider works normally - you select a directory, and you can split configuration into different files based on a particular service. I find this helps with visibility as well, since in several situations you get a hint towards which file is causing the problem, rather than having one monolithic file that you have to sift through. This would also be helpful if config validation against a schema is possible.
Part of it was also in hopes that if one file contains an error, it could be ignored allowing the others to function properly. Unfortunately Traefik made a deliberate choice to ignore _all_ files if one of them contains an error, even though the Docker provider keeps working in the same situation. I opened an issue about it and was met with an "it's not our problem,  validate your config files" response with no recommended method of doing so.
The other benefit of `extraFiles` splitting it up rather than just setting `dynamic.file` is that you can mix imperative configurations in as well - just drop a `yml/yaml/toml` file in the directory and it will pick up on it all the same. 

Lastly it allows you to define multiple `extraFiles` with their own distinct sections in the same file without the use of `lib.mkMerge`, which I find helps with code readability:

```nix
  services.traefik = {
    extraFiles = {
      "${ha}".settings = {
        http.routers."${ha}" = {
          rule = "Host(`${ha}.example.com`)";
          service = "${ha}";
          middlewares = "local-only";
        };
        http.services."${ha}".loadbalancer.servers = [{url = "http://127.0.0.1:${toString ha-port}";}];
      };
      "${mq}".settings = {
        tcp.routers."${mq}" = {
          rule = "HostSNI(`${mq}.example.com`)";
          tls = true;
          service = "${mq}";
          middlewares = "local-only";
          entryPoints = ["mqtt"];
        };
        tcp.services."${mq}".loadbalancer.servers = [{address = "127.0.0.1:${toString mq-port}";}];
      };
    };
  };
```
