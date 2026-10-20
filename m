From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Tue, 20 Oct 2026 19:10:00 +0000
Message-ID: <576379.rc4329137010@nixpkgs.nixlore.dev>
In-Reply-To: <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4329137010
X-GitHub-Login: MattSturgeon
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


The old wording "_x_ must be unspecified, null or a non-empty list." seems reasonable; I'm not convinced we need to change the wording so drastically just to compose them into one error message.

How about:
```suggestion
                These attributes must be unspecified, null or a non-empty list.
```

That said, the new "is ambiguous, use null instead" is much clearer about _why_ and _how_ to resolve. Maybe:

```suggestion
                Defining these attributes as empty lists is ambiguous. Use null instead.
```

?
