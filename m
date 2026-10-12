From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Mon, 12 Oct 2026 23:34:08 +0000
Message-ID: <543078.rc4253257581@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc4234244668@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc4234244668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4253257581
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -624,6 +666,38 @@ def window_is_visible(last_try: bool) -> bool:
> [...]
> +        delay: Duration | None = dt.timedelta(milliseconds=10),
> +        log: bool | None = True,
> +    ) -> None:
> +        """
> +        Simulate pressing a key or key chord, e.g.,
> +        `send_key("ctrl-alt-delete")`.
> +
> +        Portable key names include printable ASCII characters, function keys,

Given that we've manually implemented a translation layer between this qemu syntax and xdotool, I think it's appropriate for us to maintain our own documentation, as it's at best in sync with qemu, but may be behind (as nothing is going to keep these in sync).

I guess if we really cared about consistency, we'd update the qemu codepath to assert that we recognize all the key presses before passing them onto qemu. Not saying this is a blocker for this PR, just thinking out loud.
