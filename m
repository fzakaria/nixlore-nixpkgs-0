From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 09 Oct 2026 20:23:33 +0000
Message-ID: <543078.rc4234244668@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.8a8d00e90ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4234244668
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

After reading this, I'm left with the following questions:

- How do I do a function key? `f1`? `F1`?
- Does case sensitivity matter for other things? Does `F` do the same thing as `f`, or `shift-f`?
- `ret` and `spc` are pretty weird spelling. I assume it's for backwards compatibility with QEMU? I think it's worth calling that out explicitly, perhaps with a link to <https://en.wikibooks.org/wiki/QEMU/Monitor#sendkey_keys>.
