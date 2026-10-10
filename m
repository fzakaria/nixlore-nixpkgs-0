From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sat, 10 Oct 2026 02:34:21 +0000
Message-ID: <543078.rc4236056757@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc4234249609@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc4234249609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4236056757
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1671,6 +1725,36 @@ def check_x(_last_try: bool) -> bool:
> [...]
> +        key: str,
> +        delay: Duration | None = dt.timedelta(milliseconds=10),
> +        log: bool | None = True,
> +    ) -> None:
> +        _warn_if_numeric_duration(delay, "send_key")
> +        context = self.nested(f"sending key {repr(key)}") if log else nullcontext()
> +        with context:
> +            if len(key) == 1 and key.isprintable():

`key` interprets some characters like `+` (to build chords). So we need a path to e.g. press `+` or `!`, which is what the single character branch handles.

I'll add a comment.
