From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] Removing python2 leftovers
Date: Wed, 14 Jan 2026 22:46:05 +0000
Message-ID: <479927.c3752044148@nixpkgs.nixlore.dev>
In-Reply-To: <479927@nixpkgs.nixlore.dev>
References: <479927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479927#issuecomment-3752044148
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed with Emily, in [the python matrix channel](https://matrix.to/#/!VjfUzaKsXokUdnQcvP:nixos.org/$2uXXgNYlsRR7Yp3nKV_QirS_1KVELwuEucMWuH_ryM0?via=nixos.org&via=matrix.org&via=tchncs.de), moving the remaining packages that are used to build `resholve` will make sure we are no longer exposing them publicly 

> (...`setuptools` is the origin of the infinite recursion)
> 
> right, it relies on `python27.pkgs.{buildPythonApplication,buildPythonPackage}`
those and setuptools could be moved inside `resholve` and the `python27` package decoupled from `passthrufun.nix`
> ...
> `python27.pkgs` can just be a throw itself
it really just makes sense to move stuff into `resholve` if it's stripped down this far IMO since the resulting infrastructure will not be usable for out-of-tree users in general anyway

##

There is also a path to remove setuptools completely

> I believe you can probably drop all the `buildPython{Package,Application}` from `resholve`, and just manually `makeWrapper` the interpreter with a `PYTHONPATH` including the Oil path, its vendor path, the `configargparse` and sedparse paths. no `setuptools` at all
