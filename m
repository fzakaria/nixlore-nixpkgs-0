From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sun, 08 Feb 2026 19:07:38 +0000
Message-ID: <478109.rc2779693282@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720551194@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720551194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2779693282
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -94,25 +95,30 @@ def __init__(
> [...]
>                  tmp_dir=tmp_dir,
>                  callbacks=[self.check_polling_conditions],
>                  out_dir=self.out_dir,
>                  logger=self.logger,
>              )
> -            for cmd in cmd(start_scripts)
> +            for name, vm_start_script in zip(
> +                vm_names or (len(vm_start_scripts) * [None]), vm_start_scripts

This would only be the case when you invoke the test-driver without going the `nixos-test-driver` route which already sets that, correct?

Sounds kinda niche, so I'm not sure if it's worth keeping compatibility with it (I mean, we're not making it impossible to do this, you only have to adapt).

So, IMHO it'd be fine to force vm_names being non-None.

But I'd be curious to hear what @tfc as maintainer of this thinks.
