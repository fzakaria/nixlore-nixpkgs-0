From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aider-chat: ImportError: cannot import name '_imaging' from 'PIL'
Date: Thu, 28 Aug 2025 08:52:27 +0000
Message-ID: <437839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437839
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I have a dev shell with:
```
            (aider-chat.withOptional { withPlaywright = true; withBrowser = true; })
```
With the latest (probably happened in the last 2-3 weeks since my last `nix flake update`) unstable I get:
```
 aider --help
Traceback (most recent call last):
  File "/nix/store/rjxgpncnpvqlw42ways1v25phcdx7v3f-aider-chat-playwright-browser-0.86.1/bin/.aider-wrapped", line 6, in <module>
    from aider.main import main
  File "/nix/store/rjxgpncnpvqlw42ways1v25phcdx7v3f-aider-chat-playwright-browser-0.86.1/lib/python3.12/site-packages/aider/main.py", line 21, in <module>
    from aider import __version__, models, urls, utils
  File "/nix/store/rjxgpncnpvqlw42ways1v25phcdx7v3f-aider-chat-playwright-browser-0.86.1/lib/python3.12/site-packages/aider/models.py", line 17, in <module>
    from PIL import Image
  File "/nix/store/2skb5chrzyaswc5vpgkf8529j58s96jd-python3.13-pillow-11.3.0/lib/python3.13/site-packages/PIL/Image.py", line 90, in <module>
    from . import _imaging as core
ImportError: cannot import name '_imaging' from 'PIL' (/nix/store/2skb5chrzyaswc5vpgkf8529j58s96jd-python3.13-pillow-11.3.0/lib/python3.13/site-packages/PIL/__init__.py)
```
Line 17 is a simple PIL import
```
  1  import difflib
     2  import hashlib
     3  import importlib.resources
     4  import json
     5  import math
     6  import os
     7  import platform
     8  import sys
     9  import time
    10  from dataclasses import dataclass, fields
    11  from datetime import datetime
    12  from pathlib import Path
    13  from typing import Optional, Union
    14
    15  import json5
    16  import yaml
    17  from PIL import Image
    18
    19  from aider import __version__
    20  from aider.dump import dump  # noqa: F401
    21  from aider.llm import litellm
    22  from aider.openrouter import OpenRouterModelManager
    23  from aider.sendchat import ensure_alternating_roles, sanity_check_messages
    24  from aider.utils import check_pip_install_extra
 ```
### Steps to reproduce

Use latest unstable

Use ```    (aider-chat.withOptional { withPlaywright = true; withBrowser = true; })```
Run `nix develop`

run `aider --help`

### Expected behaviour

The help output shows.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

This command does not show any output

### Notify maintainers

@happysalada
@yzx9

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437839
