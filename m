From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] treewide: transition away from unittestFlagsArray
Date: Sat, 10 Oct 2026 22:01:38 +0000
Message-ID: <572090.rc4239357342@nixpkgs.nixlore.dev>
In-Reply-To: <572090.patch.7bd975651f67@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev> <572090.patch.7bd975651f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090#discussion_r4239357342
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -477,6 +478,19 @@ lib.extendMkDerivation {
> [...]
> +    // (
> +      let
> +        deprecatedFlagNotEmpty =
> +          attrs ? unittestFlagsArray && attrs.unittestFlagsArray != null && attrs.unittestFlagsArray != [ ];
> +        pos = builtins.unsafeGetAttrPos "unittestFlagsArray" attrs;
> +      in
> +      {
> +        ${if deprecatedFlagNotEmpty then "unittestFlagsArray" else null} = throw ''

```suggestion
        ${if deprecatedFlagNotEmpty then "unittestFlagsArray" else null} = warn ''
```

Let's warn first and throw after releasing.

I hastily skipped the warning period in that `pytestFlagsArray` banning PR. That PR was approved and merged despite the procedural flaw because there had been 3+ rounds of tree-wide `pytestFlagsArray` clean-up across 2+ release cycles, which is not the case for `unittestFlagsArray`.

(Ideally, we could add a `meta.problems` for it, so we can guard not only the arguments but also the overridden attributes. The problem is that the only semantically correct problem kind available is `kind = "broken"`, and there is currently no way to handle specific broken problems with warnings.)
