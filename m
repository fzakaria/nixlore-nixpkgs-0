From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC]python-venv: append system python's home when activating python venv
Date: Wed, 05 Nov 2025 07:29:00 +0000
Message-ID: <458510.c3489732223@nixpkgs.nixlore.dev>
In-Reply-To: <458510@nixpkgs.nixlore.dev>
References: <458510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458510#issuecomment-3489732223
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to understand the premiss here:

@qbisi You are saying the following does not work:

```
$ nix-shell -p "python3.withPackages (ps: [ps.pytest])" --command "python -m venv --system-site-packages venv"
$ source venv/bin/activate
$ pytest --version # crash: not found
```

I expected that the `source` command will add all necessary stuff to PATH such that also pytest (which is an executable in the `python3.withPackages` derivation (?)) works. But that is not the case correct ? which is sad. I assume you want that when system packages are expected also the python scripts from system are available and therfore added to PATH (that is the pytest), and IMO that is not to compare to the gcc argument of @ruro. 

Isnt this more a fix to the venv creation/activation script. But I am puzzled why it works on other Distros (they also dont add what you add to the path but pytest still works???): **why is that?**
