From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Mon, 21 Sep 2026 08:35:25 +0000
Message-ID: <535319.rc4060442779@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc4058828432@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc4058828432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r4060442779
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

> (...) but you can put the token in a file instead and pass the path of that  file to this option.

You need to put it in a file (usually something with [`agenix`](https://github.com/ryantm/agenix) or [`sops`](https://github.com/getsops/sops)).
