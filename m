From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Tue, 27 Jan 2026 15:20:29 +0000
Message-ID: <478109.rc2732531418@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720551194@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720551194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2732531418
X-GitHub-Login: kmein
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

I was not sure how backwards-compatible we want to be with respect to the test driver program being used on its own outside nixpkgs.

From all the code inside nixpkgs (which always sets names via `$vmNames` and `$containerNames`) it should not be reached at all. I tried to make sure that the old behaviour of not setting any names (and then extracting them from the start script) was still supported, so the only thing to check for was inconsistency: Does the number of provided names match the number of provided start scripts?

Do you think that is overly careful? Should I throw out the protocol of falling back to the start script name entirely and abort if no name is passed?
