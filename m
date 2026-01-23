From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 23 Jan 2026 10:05:40 +0000
Message-ID: <478109.rc2720554556@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.c4c96a76e9a9@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.c4c96a76e9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2720554556
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -148,7 +154,7 @@ def subtest(name: str) -> Iterator[None]:
>          general_symbols = dict(
>              start_all=self.start_all,
>              test_script=self.test_script,
> -            machines=self.machines,
> +            vm_machines=self.vm_machines,

Maybe call it `qemu_machines` or even `machines_qemu`? The name is a little awkward given that the m in vm stands for machine (and there are more hypervisors one could make use of here).
