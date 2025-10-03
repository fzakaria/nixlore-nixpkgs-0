From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] garak: init at 0.13.1
Date: Fri, 03 Oct 2025 19:12:43 +0000
Message-ID: <429835.c3366903266@nixpkgs.nixlore.dev>
In-Reply-To: <429835@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835#issuecomment-3366903266
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything special I need to do to have it as a module/library and a CLI tool?

Either:

1. Follow the pattern of the entries in `pkgs/top-level/python-packages.nix` that call `toPythonModule` on things in `pkgs` (like `adios2`, say)
2. Follow the pattern of (say) `pkgs/by-name/to/touying/package.nix` and do the reverse.

I prefer the second option as it allows you to accept all the Python modules upon which `garak` depends without using `with python3Packages` at all.
