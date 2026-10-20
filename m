From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Tue, 20 Oct 2026 14:35:25 +0000
Message-ID: <576379.rc4326226855@nixpkgs.nixlore.dev>
In-Reply-To: <576379.rc4325458041@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.rc4325458041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4326226855
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -435,6 +436,11 @@ lib.extendMkDerivation {
> [...]
>          problems =
>            let
> +            # enabledTest* empty check results
> +            # Hot paths, so unrolled manually.
> +            enabledTestMarkIsEmpty = finalAttrs.enabledTestMark or null == [ ];
> +            enabledTestPathIsEmpty = finalAttrs.enabledTestPath or null == [ ];
> +            enabledTestsIsEmpty = finalAttrs.enabledTests or null == [ ];
>            in

Good idea. Applied.
