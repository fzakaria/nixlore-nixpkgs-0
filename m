From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildPython*`: Document arguments unable to reference directly from `finalAttrs`
Date: Wed, 29 Apr 2026 22:13:30 +0000
Message-ID: <477007.c4347916011@nixpkgs.nixlore.dev>
In-Reply-To: <477007@nixpkgs.nixlore.dev>
References: <477007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477007#issuecomment-4347916011
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is more or less addressed by #477149, which added the following as part of [using fixed-point arguments](https://nixos.org/manual/nixpkgs/unstable#buildpythonpackage-fixed-point-arguments):[^1]

> [!note]
> Some `buildPythonPackage`/`buildPythonApplication` arguments are passed down indirectly to `stdenv.mkDerivation` via `passthru`. Therefore the final state of these attributes can be accessed via `finalAttrs.passthru.${name}`. [`<pkg>.overrideAttrs`](https://nixos.org/manual/nixpkgs/unstable#sec-pkg-overrideAttrs) can override them using the `passthru = prevAttrs.passthru // { foo = "bar"; }` pattern. Such arguments include:
>
> - `disabled`
> - `pyproject`
> - `format`
> - `build-system`
> - `dependencies`
> - `optional-dependencies`

[^1]: I don't think the manual has been build/deployed with these changes yet, though.
