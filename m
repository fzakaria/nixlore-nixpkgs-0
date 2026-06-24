From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add `shell_interact()` support for nspawn containers
Date: Wed, 24 Jun 2026 08:18:49 +0000
Message-ID: <512771.rc3465590382@nixpkgs.nixlore.dev>
In-Reply-To: <512771.patch.638e38563fee@nixpkgs.nixlore.dev>
References: <512771@nixpkgs.nixlore.dev> <512771.patch.638e38563fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512771#discussion_r3465590382
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -580,6 +580,50 @@ def stop_job(self, jobname: str, user: str | None = None) -> tuple[int, str]:
> [...]
>  
> +    def get_tty_text(self, tty: str) -> str:
> +        """
> +        Get the output printed to a given TTY.
> +
> +        Reads `/dev/tty*` and `/dev/vcs*`, which for interactive test runs are
> +        available using the QEMU test driver only. For the nspawn test driver,
> +        it works in both interactive and non-interactive settings.

Isn't this the other way around? As in: QEMU can use it in any scenario, nspawn only in interactive.
