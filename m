From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zabbix{60,70,74}.plugins.{ember-plus,mongodb,mssql,postgresql}: Init
Date: Thu, 01 Oct 2026 08:16:50 +0000
Message-ID: <567440.rc4153262560@nixpkgs.nixlore.dev>
In-Reply-To: <567440.rc4149902160@nixpkgs.nixlore.dev>
References: <567440@nixpkgs.nixlore.dev> <567440.rc4149902160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567440#discussion_r4153262560
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7519,6 +7519,18 @@ with pkgs;
> [...]
> +    plugins = {
> +      ember-plus =
> +        (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix { }).${version};
> +      mongodb =
> +        (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/mongodb.nix { }).${version};
> +      mssql = (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/mssql.nix { }).${version};
> +      nvidia-gpu =
> +        (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/nvidia-gpu.nix { }).${version};

Eh, you're right. I scrapped `nvidia-gpu` since it didn't seem to much benefit, and it only works on Zabbix 7.4. I'll create a PR to fix this (#568930)
