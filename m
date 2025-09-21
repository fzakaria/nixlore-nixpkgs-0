From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nebula: enable reloadable configuration
Date: Sun, 21 Sep 2025 07:26:15 +0000
Message-ID: <444668.rc2366028992@nixpkgs.nixlore.dev>
In-Reply-To: <444668.patch.e87f4c21117c@nixpkgs.nixlore.dev>
References: <444668@nixpkgs.nixlore.dev> <444668.patch.e87f4c21117c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444668#discussion_r2366028992
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -212,47 +268,10 @@ in
> [...]
> -                You will likely experience connectivity issues: https://nebula.defined.net/docs/config/listen/#listenport
> -              ''
> -              settings
> -          );
> +          settings = genSettings netName netCfg;
> +          generatedConfigFile = genConfigFile netName settings;
> +          configFile =
> +            if netCfg.enableReload then "/etc/nebula/${netName}-nebula.yml" else generatedConfigFile;

I think it's fine to just use this file every time regardless of the reload setting. And maybe just put it at /etc/nebula/${netName}.yml?
