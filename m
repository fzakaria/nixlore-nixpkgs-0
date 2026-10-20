From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Tue, 20 Oct 2026 13:35:01 +0000
Message-ID: <576379.rc4325568229@nixpkgs.nixlore.dev>
In-Reply-To: <576379.rc4325356700@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.rc4325356700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4325568229
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -483,7 +483,7 @@ lib.extendMkDerivation {
>                  posString = lib.optionalString (pos != null) " at ${pos.file}:${toString pos.line}";
>                in
>                ''
> -                `buildPythonPackage`/`buildPythonApplication`: Deprecated argument `stdenv` found${posString}
> +                `buildPythonPackage`/`buildPythonApplication`: ${finalAttrs.name}: Deprecated argument `stdenv` found${posString}

I suppose this also begs the question of whether other messages should follow the same pattern or not.
