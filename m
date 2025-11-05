From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC]python-venv: append system python's home when activating python venv
Date: Wed, 05 Nov 2025 09:50:47 +0000
Message-ID: <458510.c3490231590@nixpkgs.nixlore.dev>
In-Reply-To: <458510@nixpkgs.nixlore.dev>
References: <458510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458510#issuecomment-3490231590
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expected that the source command will add all necessary stuff to PATH such that also pytest (which is an executable in the python3.withPackages derivation (?)) works. But that is not the case correct ?

Yes, that's the issue i mean.

> But I am puzzled why it works on other Distros (they also dont add what you add to the path but pytest still works???): why is that?

I think python on other linux distro has no special different than that on nixos. however, those preinstalled system python scripts live in /usr/bin (e.g. on debian apt install python3-pytest), which is always in the PATH. so we always have access to pytest script no mater how we create the python-venv. That might explain why venv's activation script does not append base python's path to PATH. 

Anyway, i think the proposed change an enhancement to python venv's activation script and it has no conflict on other platforms.
