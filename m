From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: Declare runtime dependencies
Date: Wed, 18 Mar 2026 07:52:41 +0000
Message-ID: <500949.c4080431368@nixpkgs.nixlore.dev>
In-Reply-To: <500949@nixpkgs.nixlore.dev>
References: <500949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500949#issuecomment-4080431368
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > prek assumes that python are on the PATH
> 
> No, prek only needs Python and uv if you’re using Python hooks, so I don’t think they should be listed as runtime dependencies.

`uv`, at least, has to be a dependency, because a lot of projects don't install or use `uv`, and the `uv` installed by `prek` doesn't run on NixOS.

Using Python hooks doesn't necessarily mean that the project itself is Python-based, so we can't assume that Python is installed on the system either.

(Yes, this probably means we'll have to install a bunch of tools as runtime dependencies for `prek` to work with all hook types out of the box. That's not really a problem, AFAIK.)

Update: We could add flags to the prek package to allow users to exclude dependencies they don't need. Something like `withPythonDependencies` etc, and/or a global `withAllDependencies` to get a minimal/full install.`
