From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] makeSetupHook: support `__structuredAttrs`
Date: Thu, 06 Aug 2026 20:16:47 +0000
Message-ID: <548713.rc3731652481@nixpkgs.nixlore.dev>
In-Reply-To: <548713.rc3721909522@nixpkgs.nixlore.dev>
References: <548713@nixpkgs.nixlore.dev> <548713.rc3721909522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713#discussion_r3731652481
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/makesetuphook.section.md b/doc/build-helpers/special/makesetuphook.section.md
> @@ -45,11 +45,38 @@ pkgs.makeSetupHook
> [...]
> +
> +: Mapping of key to substitution value. Each `@key@` in the script is replaced by the corresponding value.
> +
> +`__structuredAttrs`
> +
> +: Whether to enable `__structuredAttrs` for the hook derivation itself (not for its consumers, which are unaffected either way).
> +  Under `__structuredAttrs`, `substitutions` is read from the structured-attrs-provided `substitutions` associative array instead of the environment.
> +  The four default substitutions above still work; everything else must be listed in `substitutions`.

> We could probably clear out all (if any) instances of this in nixpkgs, but this seems to be widely used outside nixpkgs as well. This estimation suggests about 1.6K instances: [github.com/search?type=code&q=-repo%3Anixos%2Fnixpkgs+lang%3Anix+-is%3Afork+makeSetupHook](https://github.com/search?type=code&q=-repo%3Anixos%2Fnixpkgs+lang%3Anix+-is%3Afork+makeSetupHook), and there's likely more outside github and in private repos.

I skimmed over some of these, and didn't spot any environment variables not in set in `substitutions`. Most of these hooks don't even have any `substitutions`. I'm just pretty sure that 99% of the users of `makeSetupHook` won't encounter any issues with this transition, and the 1% that maybe will encounter an issue - if they follow `nixos-unstable` they should be aware that they have taken this kind of risk. Following the release notes which you should update in this PR and in the same commit, should make it easy for them to adapt.
