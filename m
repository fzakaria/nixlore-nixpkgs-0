From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Tue, 28 Jul 2026 19:55:43 +0000
Message-ID: <540530.rc3668756336@nixpkgs.nixlore.dev>
In-Reply-To: <540530.rc3668499719@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev> <540530.rc3668499719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3668756336
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/noctalia-greeter.nix b/nixos/modules/programs/noctalia-greeter.nix
> @@ -0,0 +1,94 @@
> [...]
> +    };
> +  };
> +
> +  config =
> +    let
> +      user = config.services.greetd.settings.default_session.user;
> +      group =
> +        if config.users.users.${user}.group != "" then config.users.users.${user}.group else "greeter";

Wait could this use `builtins.tryEval` instead?
