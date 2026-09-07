From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cpufreq: support setting epp
Date: Mon, 07 Sep 2026 10:57:22 +0000
Message-ID: <520153.rc3949033351@nixpkgs.nixlore.dev>
In-Reply-To: <520153.patch.c9efb89f6eff@nixpkgs.nixlore.dev>
References: <520153@nixpkgs.nixlore.dev> <520153.patch.c9efb89f6eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520153#discussion_r3949033351
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/cpu-freq.nix b/nixos/modules/tasks/cpu-freq.nix
> @@ -34,6 +34,17 @@ in
> [...]
> +        type = types.nullOr types.str;
> +        default = null;
> +        example = "balance_performance";
> +        description = ''
> +          Configure the energy performance preference for the available CPUs.
> +          Can only be used with the `amd_pstate` or `intel_pstate` scaling
> +          drivers in active mode, and the cpufreq governor must be set to
> +          "powersave".

Maybe this last condition can be enforced via `assertions`?
