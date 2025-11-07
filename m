From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC]python-venv: append system python's home when activating python venv
Date: Fri, 07 Nov 2025 21:14:12 +0000
Message-ID: <458510.c3504998538@nixpkgs.nixlore.dev>
In-Reply-To: <458510@nixpkgs.nixlore.dev>
References: <458510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458510#issuecomment-3504998538
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ruro Thanks for elaborating on this:

> ... already be experienced enough to **understand that the pytest binary is supposed to be added to PATH by nix-shell** and therefore simply activating the venv outside of the ephemeral nix-shell environment would not "automagically" make the pytest binary available.

Hehe thats where our disagreement comes to, but I am curious because I see it totally different (but I might be wrong): IMO I would say, (example here made with pytest but holds for other python modules as well)

- `pytest` is a python module you install (typically in a venv on a certain version, its definitely not a thing you install as a package separately (in a nix-shell). Its part of your python project.

- `pytest`-module comes with a CLI executable called the same , its a python script

Therefore I expect when I activate my `venv` that the pytest module is available and also the CLI exe `pytest` (from the venv) is available. This is also the case AFAIK, **but apparently not for the venv case with system-wide packages**. Why I am not quite sure, for me this is not well aligned IMO by `venv` and should maybe adressed in the python project, but maybe @ruro could emphasize why venv chose this way and why its sane like that, I see it rather as a flaw for the system-wide case. (am I wrong?)
