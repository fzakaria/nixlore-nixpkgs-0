From: "imatpot" <imatpot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperglot: init at 0.7.3
Date: Thu, 23 Oct 2025 13:36:56 +0000
Message-ID: <444808.c3437051916@nixpkgs.nixlore.dev>
In-Reply-To: <444808@nixpkgs.nixlore.dev>
References: <444808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444808#issuecomment-3437051916
X-GitHub-Login: imatpot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails at runtime on my system:
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-444808]$ ./results/hyperglot-x86_64-linux/bin/hyperglot --version
> Traceback (most recent call last):
>   File "/nix/store/v5f2vk30gdj4js65a5n0k8krwddflrj9-hyperglot-0.7.3/bin/.hyperglot-wrapped", line 6, in <module>
>     from hyperglot.cli import cli
>   File "/nix/store/85w5y6w35hacsvk2lm8586fp1iv368rd-hyperglot-0.7.3/lib/python3.12/site-packages/hyperglot/__init__.py", line 137, in <module>
>     from hyperglot.languages import Languages
>   File "/nix/store/85w5y6w35hacsvk2lm8586fp1iv368rd-hyperglot-0.7.3/lib/python3.12/site-packages/hyperglot/languages.py", line 7, in <module>
>     from hyperglot.language import Language
>   File "/nix/store/85w5y6w35hacsvk2lm8586fp1iv368rd-hyperglot-0.7.3/lib/python3.12/site-packages/hyperglot/language.py", line 16, in <module>
>     from hyperglot.orthography import Orthography
>   File "/nix/store/85w5y6w35hacsvk2lm8586fp1iv368rd-hyperglot-0.7.3/lib/python3.12/site-packages/hyperglot/orthography.py", line 12, in <module>
>     from hyperglot.shaper import Shaper
>   File "/nix/store/85w5y6w35hacsvk2lm8586fp1iv368rd-hyperglot-0.7.3/lib/python3.12/site-packages/hyperglot/shaper.py", line 6, in <module>
>     import uharfbuzz as hb
>   File "/nix/store/vbxjn9ihmwciy0qp0g0s83237bdhv1il-python3.12-uharfbuzz-0.51.1/lib/python3.12/site-packages/uharfbuzz/__init__.py", line 6, in <module>
>     from ._harfbuzz import *
> ModuleNotFoundError: No module named 'uharfbuzz._harfbuzz'
> ```
grrr. this has happened before (https://github.com/NixOS/nixpkgs/pull/444808#issuecomment-3315441055) and i have no idea why. it still seems to work fine with `nix build` and running from `result` on my macbook, but i'll test it on my nixos when i get home
