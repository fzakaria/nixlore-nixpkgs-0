From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: actually eliminate costs if no containers are used
Date: Wed, 30 Jul 2025 02:58:09 +0000
Message-ID: <427001.rc2241423600@nixpkgs.nixlore.dev>
In-Reply-To: <427001.patch.29be71ca4946@nixpkgs.nixlore.dev>
References: <427001@nixpkgs.nixlore.dev> <427001.patch.29be71ca4946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427001#discussion_r2241423600
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -518,7 +518,7 @@ in
>  
>      boot.enableContainers = mkOption {
>        type = types.bool;
> -      default = true;
> +      default = config.containers != { };

When the default evaluates to something using `config`, you need to include a `defaultText`.

also the description needs an update, since it no longer defaults to `true` and it's not zero cost if it's set to `true` anyway.
