From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/profiles/bashless: init
Date: Fri, 26 Sep 2025 21:54:54 +0000
Message-ID: <435428.rc2383567649@nixpkgs.nixlore.dev>
In-Reply-To: <435428.patch.70852ab2da9b@nixpkgs.nixlore.dev>
References: <435428@nixpkgs.nixlore.dev> <435428.patch.70852ab2da9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435428#discussion_r2383567649
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -36,6 +36,13 @@ in
> [...]
>  
> +    environment.enableShell = lib.mkOption {
> +      default = true;
> +      description = ''
> +        Whether to enable a shell on your system.
> +      '';
> +    };
> +

I think this option needs to be marked `internal = true`. Without the `forbiddenDependenciesRegexes` from the `bashless` profile, this will have some strange effects.

1. In stage 2 `systemd.services.foo.script` *will work*, because the script will just have its own reference to bash.
2. In stage 1, `boot.initrd.systemd.services.foo.script` *will not work*, because we exclude `runtimeShell` from the initrd.

I don't think there's a very good way to avoid the confusion. Either we need `enableShell` to always create the `forbiddenDependenciesRegexes` definition to ensure there's no bash, or we need to somehow permit the `runtimeShell` in initrd when we're not doing the `bashless` profile and something actually needs it.

So I think the best thing is to just mark it as an internal detail of the bashless profile.
