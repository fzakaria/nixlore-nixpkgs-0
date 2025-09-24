From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/docker-rootless: add option to autoprune on schedule
Date: Wed, 24 Sep 2025 15:21:15 +0000
Message-ID: <445757.rc2376161977@nixpkgs.nixlore.dev>
In-Reply-To: <445757.patch.a9bc073dc592@nixpkgs.nixlore.dev>
References: <445757@nixpkgs.nixlore.dev> <445757.patch.a9bc073dc592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445757#discussion_r2376161977
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-rootless.nix b/nixos/modules/virtualisation/docker-rootless.nix
> @@ -58,6 +58,65 @@ in
>          Extra packages to add to PATH for the docker daemon process.
>        '';
>      };
> +
> +    autoPrune = {
> +      enable = mkOption {

if you look closely, you'll see that there's no `with lib;` in this scope. prepend `lib.` to every `mkOption` and `types` that you've added
