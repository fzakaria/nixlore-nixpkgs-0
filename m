From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Wed, 28 Jan 2026 10:20:42 +0000
Message-ID: <478109.rc2735936429@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720889080@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720889080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2735936429
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -424,43 +401,400 @@ def get_unit_property(
> [...]
> +
> +    def wait_until_tty_matches(self, tty: str, regexp: str, timeout: int = 900) -> None:
> +        """Wait until the visible output on the chosen TTY matches regular
> +        expression. Throws an exception on timeout.
> +        """
> +        matcher = re.compile(regexp)
> +
> +        def tty_matches(last_try: bool) -> bool:

Given that they do not even have `/dev/vcs`, I don't think it makes much sense.

And the `/dev/pts/<N>` pseudoterminals (which they do have) behave too differently from virtual consoles to support the same interface, I think.

I moved the tty methods to the QemuMachine class.
