From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/autoUpgrade: re-introduce reboot triggers
Date: Thu, 24 Sep 2026 18:48:09 +0000
Message-ID: <476361.rc4097238073@nixpkgs.nixlore.dev>
In-Reply-To: <476361.patch.f94a3a92bf52@nixpkgs.nixlore.dev>
References: <476361@nixpkgs.nixlore.dev> <476361.patch.f94a3a92bf52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476361#discussion_r4097238073
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -197,133 +214,242 @@ in
> [...]
> +    })
> +
> +    (lib.mkIf cfg.enable {
> +      assertions = [
> +        {
> +          assertion = !config.boot.isContainer;
> +          message = ''
> +            The option 'system.autoUpgrade.enable' cannot be enabled for a container.

Now that I think about it, perhaps it could/should?

e.g. https://github.com/NixOS/nixpkgs/blob/9e14c7e5250f20ebf62e317af839d92a2b161ba6/nixos/doc/manual/administration/imperative-containers.section.md says that containers support `nixos-rebuild switch` from inside the container 🤔
