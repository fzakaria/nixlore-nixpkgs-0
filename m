From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Mon, 25 May 2026 09:08:26 +0000
Message-ID: <513735.c4533043289@nixpkgs.nixlore.dev>
In-Reply-To: <513735@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#issuecomment-4533043289
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only thing I disagree IMHO is that I would prefer the cli and studio packages to be separate in by-name, as it doesn't really follow the traditional pattern of by-name.

I agree on the principle, however in this case the CLI imports studio at runtime, and nixpkgs’ Python machinery only exposes importable Python modules through the Python package set.

The official Nixpkgs manual says Python apps should generally be buildPythonApplication packages in pkgs/by-name, but if a package is both a library and app, the documented pattern is buildPythonPackage in python-packages.nix plus a pkgs/by-name toPythonApplication wrapper. See https://nixos.org/manual/nixpkgs/unstable/#topythonapplication-function
