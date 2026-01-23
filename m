From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 23 Jan 2026 11:48:33 +0000
Message-ID: <478109.rc2720889080@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2720889080
X-GitHub-Login: Ma27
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

Does it even make sense for this to have for nspawn containers?
