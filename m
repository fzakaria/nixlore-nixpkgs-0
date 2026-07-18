From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sat, 18 Jul 2026 03:20:42 +0000
Message-ID: <543078.rc3607467902@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r3607467902
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -528,6 +528,127 @@ def check_file(_last_try: bool) -> bool:
>          with self.nested(f"waiting for file '{filename}'"):
>              retry(check_file, timeout)
>  
> +    def wait_for_x(self, timeout: int = 900) -> None:

There's _probably_ no good reason for QEMU to have its own `wait_for_x`. Maybe I should add another patch to remove it.
