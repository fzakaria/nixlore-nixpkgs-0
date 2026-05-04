From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantpaper: init at 3.0.6
Date: Mon, 04 May 2026 06:56:22 +0000
Message-ID: <504660.rc3179826653@nixpkgs.nixlore.dev>
In-Reply-To: <504660.patch.b59d920e2bec@nixpkgs.nixlore.dev>
References: <504660@nixpkgs.nixlore.dev> <504660.patch.b59d920e2bec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504660#discussion_r3179826653
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      pytest-timeout
> +    ])
> +    ++ [
> +      xvfb
> +      imagemagickBig # "big" version needed for text rendering in tests
> +      poppler-utils
> +      ghostscript
> +      tesseract

Does this work for you? I had to move this to `runtimeExecDeps` to get past this crash:

```console
$ ./result/bin/scantpaper
No translations for 'scantpaper' in /nix/store/g0vychfwsbir4b0jjjxyh70k8zd7xahr-scantpaper-3.0.1/lib/python3.13/site-packages/scantpaper/../locale
No translations for 'scantpaper' in /usr/share/locale
No translations for 'scantpaper' in /usr/local/share/locale
No translations found for 'scantpaper'; falling back to untranslated strings
WARNING:session_mixins:Warning: unable to use None for temporary storage. Defaulting to /tmp instead.
Traceback (most recent call last):
  File "/nix/store/g0vychfwsbir4b0jjjxyh70k8zd7xahr-scantpaper-3.0.1/lib/python3.13/site-packages/scantpaper/app.py", line 141, in do_activate
    self.window = ApplicationWindow(application=self)
                  ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/g0vychfwsbir4b0jjjxyh70k8zd7xahr-scantpaper-3.0.1/lib/python3.13/site-packages/scantpaper/app_window.py", line 186, in __init__
    self._populate_main_window()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/g0vychfwsbir4b0jjjxyh70k8zd7xahr-scantpaper-3.0.1/lib/python3.13/site-packages/scantpaper/app_window.py", line 339, in _populate_main_window
    self._create_toolbar()
    ~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/g0vychfwsbir4b0jjjxyh70k8zd7xahr-scantpaper-3.0.1/lib/python3.13/site-packages/scantpaper/app_window.py", line 516, in _create_toolbar
    lang_msg = locale_installed(lc_messages, get_tesseract_codes())
                                             ~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/g0vychfwsbir4b0jjjxyh70k8zd7xahr-scantpaper-3.0.1/lib/python3.13/site-packages/scantpaper/tesseract.py", line 169, in get_tesseract_codes
    _codes = re.split(r"\n", proc.stdout)
  File "/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/re/__init__.py", line 267, in split
    return _compile(pattern, flags).split(string, maxsplit)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
TypeError: expected string or bytes-like object, got 'NoneType'
```
