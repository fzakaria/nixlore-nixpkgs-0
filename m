From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC]python-venv: append system python's home when activating python venv
Date: Tue, 04 Nov 2025 17:56:51 +0000
Message-ID: <458510.c3487369034@nixpkgs.nixlore.dev>
In-Reply-To: <458510@nixpkgs.nixlore.dev>
References: <458510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458510#issuecomment-3487369034
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation is to get-rid of typing nix-shell again when activating python venv. And make it easier creating an ad-hoc python develop envrionment.
Yes, I can use nix-direnv and shell.nix for automatic creating a custom developing shell. However, that way has less intergration with those IDE e.g. vscode's jupyter/python plugin. It also introduce difficulty for people who are not familiar with nix/nixpkgs and want to have a try with nixpkgs's pythonPackages.

It seems to me the natural behavior we have access to system python's scripts if only we enable system-site-packages. This logical will not hurt other platforms or linux-distro as their system's python is always in the PATH.
