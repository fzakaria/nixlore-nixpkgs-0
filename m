From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: input-remapper: GUI won't work with service unless $SHELL is set to use bash
Date: Fri, 08 May 2026 16:23:22 +0000
Message-ID: <508022.c4407997427@nixpkgs.nixlore.dev>
In-Reply-To: <508022@nixpkgs.nixlore.dev>
References: <508022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508022#issuecomment-4407997427
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having some trouble reproducing this, with my $SHELL set to fish, with home-manager to configure that.
```
$ input-remapper-gtk
/nix/store/z4z3rv4l9bdvailc7jhjsyirpfjimq3a-input-remapper-2.2.0/lib/python3.13/site-packages/inputremapper/configs/data.py:28: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
  import pkg_resources
input-remapper-gtk 2.2.0 refs/tags/2.2.0 https://github.com/sezanzeb/input-remapper
python-evdev 1.9.3
/nix/store/z4z3rv4l9bdvailc7jhjsyirpfjimq3a-input-remapper-2.2.0/lib/python3.13/site-packages/inputremapper/logging/logger.py:157: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
  import pkg_resources
Done
Connected to the service
…
$ cat /etc/shells
/run/current-system/sw/bin/fish
/nix/store/7j67sgfphcfv9ri0ijvbrpran3zvz94w-fish-4.6.0/bin/fish
/run/current-system/sw/bin/bash
/run/current-system/sw/bin/sh
/nix/store/4bwbk4an4bx7cb8xwffghvjjyfyl7m2i-bash-interactive-5.3p9/bin/bash
/nix/store/4bwbk4an4bx7cb8xwffghvjjyfyl7m2i-bash-interactive-5.3p9/bin/sh
/bin/sh
$ echo $SHELL
/run/current-system/sw/bin/fish
```
What does your $SHELL end up as by default?
