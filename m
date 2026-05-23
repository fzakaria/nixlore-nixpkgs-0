From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration-ng: harden user-unit migration second pass
Date: Sat, 23 May 2026 10:55:34 +0000
Message-ID: <517768.rc3292609970@nixpkgs.nixlore.dev>
In-Reply-To: <517768.rc3289783908@nixpkgs.nixlore.dev>
References: <517768@nixpkgs.nixlore.dev> <517768.rc3289783908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517768#discussion_r3292609970
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -322,6 +322,7 @@ in
>          description = "Run user-specific NixOS activation";
>          script = config.system.userActivationScripts.script;
>          unitConfig.ConditionUser = "!@system";
> +        unitConfig.DefaultDependencies = false;

I pushed a different approach. The test was succeeding with `DefaultDependencies=False` only because the activation service was started earlier, and when stc then explicitly restarted it again, the first run got killed. So we had a race condition that in the test led to running the service 1.5 times.

I think the proper fix is to set `RemainAfterExit=True` so that activating `default.target` doesn't start it, and only the explicit restart that we already had starts it.

@ElvishJerricco does this look better now?
