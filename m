From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 23 Jan 2026 10:04:40 +0000
Message-ID: <478109.rc2720551194@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.c4c96a76e9a9@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.c4c96a76e9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2720551194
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

In what case can the vm_name here be None? I'm aware that there's the `create_machine` case, but is this also a thing when the driver starts?

EDIT: Now that I think of it, how is this even reachable? Wouldn't this trigger the assertion in the entrypoint already?
