From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/fixed-point-arguments: restructure chapter to make it more approachable
Date: Wed, 01 Jul 2026 20:04:17 +0000
Message-ID: <537509.rc3508733398@nixpkgs.nixlore.dev>
In-Reply-To: <537509.patch.993dc495e86f@nixpkgs.nixlore.dev>
References: <537509@nixpkgs.nixlore.dev> <537509.patch.993dc495e86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537509#discussion_r3508733398
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -1,46 +1,41 @@
> [...]
> +The function's input, conventionally named `finalAttrs`, is the final state of the attribute set. Here `src` reads `finalAttrs.version` instead of repeating the version string. A build helper like this is said to accept **fixed-point arguments**.
> 
> -Besides overriding, `lib.extendMkDerivation` also supports `excludeDrvArgNames` to optionally exclude some arguments in the input fixed-point arguments from passing down to the base build helper (specified as `constructDrv`).
> +This is what makes a package easy to override: attributes that reference each other through `finalAttrs` stay correct when someone changes one of them, because they all resolve to the final values. For an example of what an override looks like, see [`<pkg>.overrideAttrs`](#sec-pkg-overrideAttrs).
> 
> -:::{.example #ex-build-helpers-extendMkDerivation}
> +`rec` cannot do this: its self-references are fixed when the set is defined and ignore later overrides.
> +See [recursive attributes in `mkDerivation`](#mkderivation-recursive-attributes) for the underlying mechanism.

Ambiguous reference. Despite the link text this may as well refer to the underlying mechanism of `rec`.
