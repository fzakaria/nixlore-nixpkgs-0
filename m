From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 25 Jun 2026 10:25:44 +0000
Message-ID: <527621.rc3473653745@nixpkgs.nixlore.dev>
In-Reply-To: <527621.patch.0bb6415b550b@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.patch.0bb6415b550b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3473653745
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,442 @@
> [...]
> +    if pruned ? upstream_oauth2 && pruned.upstream_oauth2 == { } then
> +      removeAttrs pruned [ "upstream_oauth2" ]
> +    else
> +      pruned;
> +  configFile = format.generate "config.yaml" finalSettings;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [

@transcaffeine @teutat3s @NickCao so I wonder if this might be something that fits the definition of the Matrix maintainer team, but this depends on you all being comfortable with it.

I believe this is the main motivation for @skowalak to join, though he's also interested in helping out with synapse et al..
