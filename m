From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Mon, 14 Sep 2026 04:12:16 +0000
Message-ID: <543078.rc4002155423@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc3972365099@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc3972365099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4002155423
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1781,7 +1781,11 @@ def _execute(
>          # NOTE If the test calls switch-to-configuration (with a differently configured specialization)
>          # this will use the /etc/profile of the new specialisation while `QemuMachine` nodes
>          # will continue to use the original /etc/profile.
> -        command = f"set -eo pipefail; USER=root HOME=/root source /etc/profile; set -u; {command}"
> +        command = (
> +            "set -eo pipefail; "
> +            "export USER=root HOME=/root DISPLAY=:0.0; "

It probably didn't work, but also probably nothing relied on it to work. I split the bug fix in a separate commit.
