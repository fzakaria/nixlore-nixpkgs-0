From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/fixed-point-arguments: restructure chapter to make it more approachable
Date: Wed, 01 Jul 2026 20:08:53 +0000
Message-ID: <537509.rc3508760173@nixpkgs.nixlore.dev>
In-Reply-To: <537509.patch.993dc495e86f@nixpkgs.nixlore.dev>
References: <537509@nixpkgs.nixlore.dev> <537509.patch.993dc495e86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537509#discussion_r3508760173
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -1,46 +1,41 @@
> [...]
> +  };
> +})
> +```
> -Developers can use the Nixpkgs library function [`lib.customisation.extendMkDerivation`](#function-library-lib.customisation.extendMkDerivation) to define a build helper supporting fixed-point arguments from an existing one with such support, with an attribute overlay similar to the one taken by [`<pkg>.overrideAttrs`](#sec-pkg-overrideAttrs).
> +The function's input, conventionally named `finalAttrs`, is the final state of the attribute set. Here `src` reads `finalAttrs.version` instead of repeating the version string. A build helper like this is said to accept **fixed-point arguments**.
> 
> -Besides overriding, `lib.extendMkDerivation` also supports `excludeDrvArgNames` to optionally exclude some arguments in the input fixed-point arguments from passing down to the base build helper (specified as `constructDrv`).
> +This is what makes a package easy to override: attributes that reference each other through `finalAttrs` stay correct when someone changes one of them, because they all resolve to the final values. For an example of what an override looks like, see [`<pkg>.overrideAttrs`](#sec-pkg-overrideAttrs).

Never use value judgement. Something easy for you may be insurmountable for someone else. It is sometimes okay to compare how easy one thing is versus another, if you can make it evident through demonstration. But here it doesn't even make much sense, because you'd be advertising instead of listing what's there: "this is easier than that" -- so why do we have the less easy thing in the first place? That's for explanation (why things were made a certain way, could be done e.g. in the release notes) to answer, not reference documentation.

Just state the facts.

```suggestion
Attributes that reference each other through `finalAttrs` stay correct when changing any of them with [`overrideAttrs`](#sec-pkg-overrideAttrs), because they all access the final values of the fixed-point computation.
```
