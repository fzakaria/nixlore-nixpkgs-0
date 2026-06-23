From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add `shell_interact()` support for nspawn containers
Date: Tue, 23 Jun 2026 07:11:14 +0000
Message-ID: <512771.rc3457729617@nixpkgs.nixlore.dev>
In-Reply-To: <512771.patch.638e38563fee@nixpkgs.nixlore.dev>
References: <512771@nixpkgs.nixlore.dev> <512771.patch.638e38563fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512771#discussion_r3457729617
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -580,6 +580,50 @@ def stop_job(self, jobname: str, user: str | None = None) -> tuple[int, str]:
> [...]
> +
> +    def wait_until_tty_matches(self, tty: str, regexp: str, timeout: int = 900) -> None:
> +        """Wait until the visible output on the chosen TTY matches regular
> +        expression. Throws an exception on timeout.
> +
> +        Reads `/dev/tty*` and `/dev/vcs*`, which only exist when the machine is
> +        run via the interactive driver, not in the Nix sandbox. Intended for
> +        interactive test development only.

see above
