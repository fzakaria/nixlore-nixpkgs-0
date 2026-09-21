From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Mon, 21 Sep 2026 15:05:07 +0000
Message-ID: <535319.rc4063431907@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc4058828432@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc4058828432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r4063431907
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -324,156 +422,47 @@ in
> [...]
>                    type = lib.types.nullOr lib.types.path;
>                    example = "/run/crowdsec/console_token.yaml";
>                    description = ''
>                      The Console Token file to use.
> +
> +                    Normally you would do `cscli enroll <token>`, but you can put the token in a file instead and pass the path of that  file to this option.
> +
> +                    The token is available by clicking the "Enroll command" button at <https://app.crowdsec.net/security-engines?distribution=linux>

> Wait, if there is a plain string inside why the file has name = console_token.yaml - it's not a YAML file then. If it is a YAML file, what is the structure of this file? YAML is not just one plain string.

hm... fair point. I'll fix the example and rename it to a `.txt` file.
It should be just a file with the token inside.
