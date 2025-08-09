From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.eaf-airshare: init at 0-unstable-2023-07-11
Date: Sat, 09 Aug 2025 14:01:02 +0000
Message-ID: <430639.rc2264734835@nixpkgs.nixlore.dev>
In-Reply-To: <430639.rc2250021554@nixpkgs.nixlore.dev>
References: <430639@nixpkgs.nixlore.dev> <430639.rc2250021554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430639#discussion_r2264734835
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-airshare/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-airshare/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +     "*.py")
> +  '';
> +
> +  passthru = {
> +    updateScript = unstableGitUpdater { };
> +    eafPythonDeps =
> +      ps: with ps; [
> +        pillow

The EAF will create a buffer named `*eaf*` to show logs and debug information when startup. When remove `pillow`, it shows:
```
Traceback (most recent call last):
  File "/nix/store/czkr5inp4303lrb712iqz9fxghbjlp3l-emacs-eaf-0-unstable-2025-08-01/share/emacs/site-lisp/elpa/eaf-20250801.0/core/utils.py", line 56, in on_signal_received
    self._func(obj, *args, **kwargs)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yb0qyc6akbzwk4lz9jr9z01qrqr8y5f1-emacs-packages-deps/share/emacs/site-lisp/elpa/eaf-20250801.0/eaf.py", line 156, in new_buffer
    self.create_buffer(buffer_id, url, module_path, arguments)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yb0qyc6akbzwk4lz9jr9z01qrqr8y5f1-emacs-packages-deps/share/emacs/site-lisp/elpa/eaf-20250801.0/eaf.py", line 174, in create_buffer
    app_buffer = module.AppBuffer(buffer_id, url, arguments)
  File "/nix/store/yb0qyc6akbzwk4lz9jr9z01qrqr8y5f1-emacs-packages-deps/share/emacs/site-lisp/elpa/eaf-20250801.0/app/eaf-airshare-20230711.0/buffer.py", line 33, in __init__
    self.add_widget(AirShareWidget(url, self.theme_foreground_color))
                    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yb0qyc6akbzwk4lz9jr9z01qrqr8y5f1-emacs-packages-deps/share/emacs/site-lisp/elpa/eaf-20250801.0/app/eaf-airshare-20230711.0/buffer.py", line 75, in __init__
    self.qrcode_label.setPixmap(get_qrcode_pixmap(url))
                                ~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/czkr5inp4303lrb712iqz9fxghbjlp3l-emacs-eaf-0-unstable-2025-08-01/share/emacs/site-lisp/elpa/eaf-20250801.0/core/utils.py", line 391, in get_qrcode_pixmap
    img = qrcode.make(content)
  File "/nix/store/kv7v7zlmfmdn0d87vhssk9synckci599-python3-3.13.5-env/lib/python3.13/site-packages/qrcode/main.py", line 25, in make
    return qr.make_image()
           ~~~~~~~~~~~~~^^
  File "/nix/store/kv7v7zlmfmdn0d87vhssk9synckci599-python3-3.13.5-env/lib/python3.13/site-packages/qrcode/main.py", line 364, in make_image
    from qrcode.image.pil import Image, PilImage
  File "/nix/store/kv7v7zlmfmdn0d87vhssk9synckci599-python3-3.13.5-env/lib/python3.13/site-packages/qrcode/image/pil.py", line 2, in <module>
    from PIL import Image, ImageDraw
ModuleNotFoundError: No module named 'PIL'
```
This means that `pillow` is required by the `qrcode` python package. And in the nixpkgs' python qrcode source, we can find:
```
  optional-dependencies = {
    pil = [ pillow ];
    png = [ pypng ];
    all = [
      pypng
      pillow
    ];
  };
```
That is, the pillow is a optional dependency of qrcode.

So I think maybe this is not a bug and keep `pillow` as a python dependency is okay. While using EAF's `install.py` script to install eaf-airshare does not need `pillow` dependency （It use `pip3` to install python package and may install `pillow` automatically).
