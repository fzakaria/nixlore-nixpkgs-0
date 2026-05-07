From: "daemonfire300" <daemonfire300@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/step-ca: add flag to enable debug logging
Date: Thu, 07 May 2026 08:22:05 +0000
Message-ID: <515081.rc3199957298@nixpkgs.nixlore.dev>
In-Reply-To: <515081.rc3198022083@nixpkgs.nixlore.dev>
References: <515081@nixpkgs.nixlore.dev> <515081.rc3198022083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515081#discussion_r3199957298
X-GitHub-Login: daemonfire300
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -16,6 +16,15 @@ in
> [...]
> +        type = lib.types.bool;
> +        default = false;
> +        example = true;
> +        description = ''
> +          Sets the environment variable to run step-ca with debug logging by adding `STEPDEBUG = "1"` to
> +          {option}`systemd.services.step-ca.environment`.
> +        '';
> +      };

Totally see your point there, and agree. Wanted to ask in the forum, but forgot to: What the canonical way is for nixOS module w.r.t. to these changes.

The reason why I made an explicit flag in the end was:

1. It is the only ENV variable that is prominent in the step-ca config docs (https://smallstep.com/docs/step-ca/configuration/#environment-variables)
2. Enabling/disabling debug logs is a very prominent feature and not something niche

I see no problem with exposing the underlying `systemd.services.step-ca.environment`, in the sense that I do not know better w.r.t to - as I said earlier what is canonical or best practice for nixOS modules.

Also thank you very much for taking the time and reviewing this tiny PR, I know there a tons of open PRs.
