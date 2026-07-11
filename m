From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Sat, 11 Jul 2026 14:40:39 +0000
Message-ID: <535695.rc3564390701@nixpkgs.nixlore.dev>
In-Reply-To: <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev> <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#discussion_r3564390701
X-GitHub-Login: KiaraGrouwstra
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

at the risk of being rude by commenting post-approve (if not post-merge) still, my nit here would be we should probably make this a sub-module of boolean options for correctness (duplicates here would not make sense) to prevent people having to change their config to accommodate such a change later.
