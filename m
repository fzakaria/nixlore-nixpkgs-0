From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Wed, 09 Sep 2026 19:44:48 +0000
Message-ID: <543078.rc3972365099@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r3972365099
X-GitHub-Login: jfly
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

I don't understand how this worked before. If I'm reading this correctly, the old code did create proper environment variables, but only for the `source` call, and then they'd be cleared afterwards (TIL some more the nuances around bash's `FOO=... <cmd>` construct).

I guess this just did not work, and we have a fix rolled up in here? It would be nice to update the commit message accordingly, it does not call this out. Bonus points for making the export fix a separate commit, but that's totally your call.
