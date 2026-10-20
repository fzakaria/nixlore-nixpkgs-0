From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Tue, 20 Oct 2026 23:42:42 +0000
Message-ID: <576379.rc4331508228@nixpkgs.nixlore.dev>
In-Reply-To: <576379.rc4329137010@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.rc4329137010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4331508228
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -468,12 +470,80 @@ lib.extendMkDerivation {
> [...]
> +                  )
> +                  [
> +                    "enabledTestMark"
> +                    "enabledTestPath"
> +                    "enabledTests"
> +                  ]
> +              ++ ''
> +                enabledTest* as empty lists are ambiguous. Use null instead.

Do you think that "Use `null` instead" sentence would give people the false impression that they have to specify it as `null` to opt out white-listing?

People could simply omit it when calling `buildPythonPackage`, but they have to *override* with `null` to achieve the same goal.
