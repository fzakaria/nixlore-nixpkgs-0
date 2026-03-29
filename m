From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantpaper: init at 3.0.6
Date: Sun, 29 Mar 2026 11:04:02 +0000
Message-ID: <504660.rc3006033804@nixpkgs.nixlore.dev>
In-Reply-To: <504660.patch.b59d920e2bec@nixpkgs.nixlore.dev>
References: <504660@nixpkgs.nixlore.dev> <504660.patch.b59d920e2bec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504660#discussion_r3006033804
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      pytest-black
> +      pytest-cov
> +      pytest-mock
> +      pytest-xvfb
> +      pytest-timeout
> +    ])
> +    ++ [
> +      xvfb

A few tests related to the GUI are failing with the following error.

```
scantpaper> scantpaper/tests/test_app_window.py:167:
scantpaper> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
scantpaper> scantpaper/app_window.py:186: in __init__
scantpaper>     self._populate_main_window()
scantpaper> scantpaper/app_window.py:339: in _populate_main_window
scantpaper>     self._create_toolbar()
scantpaper> scantpaper/app_window.py:516: in _create_toolbar
scantpaper>     lang_msg = locale_installed(lc_messages, get_tesseract_codes())
scantpaper>                                              ^^^^^^^^^^^^^^^^^^^^^
scantpaper> scantpaper/tesseract.py:169: in get_tesseract_codes
scantpaper>     _codes = re.split(r"\n", proc.stdout)
scantpaper>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
scantpaper> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

[...]

scantpaper> >       return _compile(pattern, flags).split(string, maxsplit)
scantpaper>                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
scantpaper> E       TypeError: expected string or bytes-like object, got 'NoneType'
scantpaper>
scantpaper> /nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/re/__init__.py:267: TypeError
scantpaper> ---------------------------- Captured stderr setup -----------------------------
scantpaper>
scantpaper> (com.github.scantpaper:638): Gtk-CRITICAL **: 21:11:35.670: New application windows must be added after the GApplication::startup signal has been emitted.
```

I'm not sure how to solve this. Help is welcome.
