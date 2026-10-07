From: "jimbob88" <jimbob88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manim-slides: presentation not working
Date: Wed, 07 Oct 2026 13:03:07 +0000
Message-ID: <440756.c6038491692@nixpkgs.nixlore.dev>
In-Reply-To: <440756@nixpkgs.nixlore.dev>
References: <440756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440756#issuecomment-6038491692
X-GitHub-Login: jimbob88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Came across this issue when trying to fix `qtpy.QtBindingsNotFoundError: No Qt bindings could be found` as raised in the last comment.
> 
> For somebody looking at this in the future and wanting to save hours of work, I'd thought I'd share my solution (after torturing Gemini). My setup involves using uv to provide the qt bindings, manimCE, and manim-slides.
> 
> [My flake.nix behemoth](https://github.com/RowanTL/manim-projects/blob/f736481d1a4e6425b74f3d48a674e2258937f3ec/flake.nix)
> 
> Still new to nix.

I encountered the same bug when using a devenv, in particular, this error is caused by:

`qtpy.QtBindingsNotFoundError: No Qt bindings could be found` was caused for me by:

```python
from PySide6.QtCore import __version__
```

Running this inside a REPL so the issue can actually be debugged found that the libgl package was missing. Adding the gl bindings fixed this issue for me (opening up the subsequent can of worms that your flake example helps fix).
