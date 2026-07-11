From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Sat, 11 Jul 2026 15:03:04 +0000
Message-ID: <535695.rc3564433571@nixpkgs.nixlore.dev>
In-Reply-To: <535695.rc3564390701@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev> <535695.rc3564390701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#discussion_r3564433571
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -49,6 +50,53 @@ in
> [...]
> +        description = ''
> +          Command used for reloading in the underlying service manager to reload.
> +        '';
> +      };
>      };
> +
> +    notificationProtocol = mkOption {
> +      type = types.listOf (

Again like this was discussed by @aanderse, It could be mentioned in the future. 
But for now there is no need to have a sub-module of boolean options, unless there is specific setting to readiness notification protocols which I assume from my research, there is not, hence it doesn't really need a sub-module. 

We already have in apply to make it unique so in the case of duplicates it doesn't matter, but however in upstream nixpkgs reviews as @aanderse said, we should encourage the user to not make duplicates in the notificationProtocol setting.
