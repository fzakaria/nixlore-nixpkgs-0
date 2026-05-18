From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: allow disabling entirely
Date: Mon, 18 May 2026 15:24:09 +0000
Message-ID: <512541.rc3260063242@nixpkgs.nixlore.dev>
In-Reply-To: <512541.rc3127328261@nixpkgs.nixlore.dev>
References: <512541@nixpkgs.nixlore.dev> <512541.rc3127328261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512541#discussion_r3260063242
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2463,200 +2474,207 @@ in
> [...]
> -      }
> -    ];
> +  config = lib.mkMerge [
> +    {
> +      warnings = lib.optional (
> +        !config.security.pam.enable && !config.boot.isContainer
> +      ) "PAM disabled but boot.isContainer is not set.";
> +    }

@aanderse - fair point; the warning is also bad for embedded use cases. But, without this PR, stock NixOS doesn't have a way to disable PAM at all. What's being done in embedded at the moment, typically? Locally patching PAM out or accepting the size penalty or something else entirely?

I'm not fundamentally against removing the warning, especially if it makes merging easier (I'm certainly being outvoted right now!), but I remain concerned that this PR introduces an entirely new way to quite badly misconfigure a desktop or traditional server, which is detectable at configuration evaluation time, jumping all the way from 'not even possible' to 'not even emitting a warning'. I think it might make sense for there to be a way for embedded users to set a flag to shut up this warning (and various others that are primarily aimed at desktops etc but which don't make sense for embedded) along the lines of `boot.isContainer`.
