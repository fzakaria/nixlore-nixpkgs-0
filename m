From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Sun, 24 May 2026 18:42:08 +0000
Message-ID: <496325.rc3295132492@nixpkgs.nixlore.dev>
In-Reply-To: <496325.rc3293979241@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.rc3293979241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r3295132492
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,338 @@
> [...]
> +      acc: _: instance:
> +      acc
> +      ++ [
> +        {
> +          assertion = instance.registrationTokenFile != null -> instance.url != null;
> +          message = "forgejo.runner.instances.${instance.name}.registrationTokenFile requires `url` to be set.";
> +        }
> +      ]

Thanks, this is a good find.
