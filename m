From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC]python-venv: append system python's home when activating python venv
Date: Tue, 04 Nov 2025 18:48:27 +0000
Message-ID: <458510.c3487553989@nixpkgs.nixlore.dev>
In-Reply-To: <458510@nixpkgs.nixlore.dev>
References: <458510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458510#issuecomment-3487553989
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main argument is about what we expected from python-venv's activate script created via
`nix-shell -p "python3.withPackages (ps: [ps.pytest])" --command "python -m venv --system-site-packages venv"`
and then the legitimacy to append base python's path to system PATH.

IMO, this python-venv inheriting system-site-package should functionaly the same as we do 'python -m venv --system-site-packages venv' on other linux distro with system pytest preinstalled. Not to mimic the effect calling `nix-shell`. It won't be a problem to other linux distro since pytest is always in the PATH, so this is a special case for nixpkgs only. But it won't hurt to other linux distros, if we agree on this change, we can make a PEP standard to upstream and patch fix virtualenv/pipenv/uv venv/pipx / etc.
