From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperglot: init at 0.7.3
Date: Sun, 21 Sep 2025 02:48:19 +0000
Message-ID: <444808.c3315453712@nixpkgs.nixlore.dev>
In-Reply-To: <444808@nixpkgs.nixlore.dev>
References: <444808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444808#issuecomment-3315453712
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still the same error. Full error message:
```
Traceback (most recent call last):
  File "/nix/store/6ywsxxszh50x6wpln8z6k1r0kg1qb4a8-hyperglot-0.7.2/bin/.hyperglot-wrapped", line 6, in <module>
    from hyperglot.cli import cli
  File "/nix/store/zigjclrwx7vaz9a494i70py578pbdm58-hyperglot-0.7.2/lib/python3.12/site-packages/hyperglot/__init__.py", line 137, in <module>
    from hyperglot.languages import Languages
  File "/nix/store/zigjclrwx7vaz9a494i70py578pbdm58-hyperglot-0.7.2/lib/python3.12/site-packages/hyperglot/languages.py", line 7, in <module>
    from hyperglot.language import Language
  File "/nix/store/zigjclrwx7vaz9a494i70py578pbdm58-hyperglot-0.7.2/lib/python3.12/site-packages/hyperglot/language.py", line 16, in <module>
    from hyperglot.orthography import Orthography
  File "/nix/store/zigjclrwx7vaz9a494i70py578pbdm58-hyperglot-0.7.2/lib/python3.12/site-packages/hyperglot/orthography.py", line 12, in <module>
    from hyperglot.shaper import Shaper
  File "/nix/store/zigjclrwx7vaz9a494i70py578pbdm58-hyperglot-0.7.2/lib/python3.12/site-packages/hyperglot/shaper.py", line 6, in <module>
    import uharfbuzz as hb
  File "/nix/store/i1kddafv9fn8mzmqzmx0fxcljrszyayd-python3.12-uharfbuzz-0.51.1/lib/python3.12/site-packages/uharfbuzz/__init__.py", line 6, in <module>
    from ._harfbuzz import *
ModuleNotFoundError: No module named 'uharfbuzz._harfbuzz'
```
Apparently `uharfbuzz` is found, but `uharfbuzz._harfbuzz` is not, so it is actually not a dependency problem. I am not sure what is happening here because it worked when I ran it in your initial packaging (which is not essentially different from the current packaging). However running `result/bin/hyperglot` directly works, so I would consider it not a problem.
