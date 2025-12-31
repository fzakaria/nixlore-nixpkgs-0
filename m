From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita6: init at 6.0.0-prealpha-5a2359089a
Date: Wed, 31 Dec 2025 18:27:53 +0000
Message-ID: <471326.c3702666475@nixpkgs.nixlore.dev>
In-Reply-To: <471326@nixpkgs.nixlore.dev>
References: <471326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471326#issuecomment-3702666475
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried out this package and didn't run into any major problems. Even pen pressure sensing works fine on Wayland (although I had to set `QT_QPA_PLATFORM=wayland` to make krita6 use Wayland).

Also, I noticed that during startup `krita6` outputs
```
krita.scripting: "Traceback (most recent call last):"
krita.scripting: "  File \"/nix/store/vxqnwr863w7rqs18qrmyjjism10ggq0v-krita-unwrapped-6.0.0-prealpha-5a2359089a/lib/krita-python-libs/krita/__init__.py\", line 11, in <module>"
krita.scripting: "    from .api import *"
krita.scripting: "  File \"/nix/store/vxqnwr863w7rqs18qrmyjjism10ggq0v-krita-unwrapped-6.0.0-prealpha-5a2359089a/lib/krita-python-libs/krita/api.py\", line 15, in <module>"
krita.scripting: "    from PyKrita.krita import *"
krita.scripting: "ModuleNotFoundError: No module named 'PyQt6'"
krita.scripting: "Could not import krita"
```
because the `krita6` package is unwrapped.
