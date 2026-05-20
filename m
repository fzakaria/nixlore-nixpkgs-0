From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-7.0: init at 7.0.6, opensearch-2: reinit at 2.19.5
Date: Wed, 20 May 2026 20:16:48 +0000
Message-ID: <508573.rc3276903089@nixpkgs.nixlore.dev>
In-Reply-To: <508573.patch.4432ff3c2ff5@nixpkgs.nixlore.dev>
References: <508573@nixpkgs.nixlore.dev> <508573.patch.4432ff3c2ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508573#discussion_r3276903089
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/graylog.nix b/nixos/modules/services/logging/graylog.nix
> @@ -7,144 +7,196 @@
> [...]
>  
> -      plugins = lib.mkOption {
> -        description = "Extra graylog plugins";
> -        default = [ ];
> -        type = lib.types.listOf lib.types.package;
> -      };
> +    elasticsearchHosts = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;

```suggestion
      type = lib.types.listOf lib.types.str;
      apply = lib.concatStringsSep ",";
```
