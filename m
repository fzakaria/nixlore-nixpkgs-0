From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Tue, 20 Oct 2026 14:08:57 +0000
Message-ID: <576379.rc4325932966@nixpkgs.nixlore.dev>
In-Reply-To: <576379.rc4325285225@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.rc4325285225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4325932966
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -435,6 +436,11 @@ lib.extendMkDerivation {
>        // {
>          problems =
>            let
> +            # enabledTest* empty check results
> +            # Hot paths, so unrolled manually.

I meant to use them together with `optitionalString` to compose the error message. (I forgot about that condition.)

Since the error message is a cold path, I could instead inline these variables on the hot path and recompute them on the cold path.
