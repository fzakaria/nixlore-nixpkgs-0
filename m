From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration-ng: harden user-unit migration second pass
Date: Fri, 22 May 2026 17:14:59 +0000
Message-ID: <517768.rc3290102476@nixpkgs.nixlore.dev>
In-Reply-To: <517768.rc3289783908@nixpkgs.nixlore.dev>
References: <517768@nixpkgs.nixlore.dev> <517768.rc3289783908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517768#discussion_r3290102476
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -322,6 +322,7 @@ in
>          description = "Run user-specific NixOS activation";
>          script = config.system.userActivationScripts.script;
>          unitConfig.ConditionUser = "!@system";
> +        unitConfig.DefaultDependencies = false;

> Without this, it'd be restarted a second time because stc-ng always restarts default.target.

I understand the problem the commit message describes. What I don't understand is how this fixes it. I don't see how it has any effect on that behavior whatsoever.

> This fix is analogous to what's already being done for the system-wide nixos-activation.service.

Uh, there *isn't* a system-wide `nixos-activation.service`?
