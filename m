From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration-ng: harden user-unit migration second pass
Date: Fri, 22 May 2026 16:29:07 +0000
Message-ID: <517768.rc3289822733@nixpkgs.nixlore.dev>
In-Reply-To: <517768.rc3289783908@nixpkgs.nixlore.dev>
References: <517768@nixpkgs.nixlore.dev> <517768.rc3289783908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517768#discussion_r3289822733
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -322,6 +322,7 @@ in
>          description = "Run user-specific NixOS activation";
>          script = config.system.userActivationScripts.script;
>          unitConfig.ConditionUser = "!@system";
> +        unitConfig.DefaultDependencies = false;

`nixos-activation.service` is explicitly restarted by stc-ng. Without this, it'd be restarted a second time because stc-ng always restarts default.target.

This fix is analogous to what's already being done for the system-wide nixos-activation.service.
