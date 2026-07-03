From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] funkwhale: init at 2.0.18; nixos/funkwhale: init module
Date: Fri, 03 Jul 2026 12:38:19 +0000
Message-ID: <512046.rc3519884481@nixpkgs.nixlore.dev>
In-Reply-To: <512046.patch.68692e0f3ee9@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev> <512046.patch.68692e0f3ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046#discussion_r3519884481
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
> @@ -0,0 +1,559 @@
> [...]
> +            requiredBy = [ "funkwhale.target" ];
> +
> +            script = ''
> +              if [[ ! -v DJANGO_SECRET_KEY ]]; then
> +                echo "No \`DJANGO_SECRET_KEY\` found, auto-generating one."
> +                ${pythonEnv.interpreter} -c \
> +                  "from django.core.management.utils import get_random_secret_key; \
> +                  print(f'DJANGO_SECRET_KEY=\"{get_random_secret_key()}\"')" \

I got a secret key containing / starting with `$` characters from this on first run, which got interpreted as a variable expansion and caused everything to fail to start. So this generated value should either be escaped, or instead use something like `openssl rand -base64 32` to generate a random key. I'd find the latter cleaner.
