From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] makeSetupHook: support `__structuredAttrs`
Date: Wed, 05 Aug 2026 19:16:25 +0000
Message-ID: <548713.rc3723345178@nixpkgs.nixlore.dev>
In-Reply-To: <548713.rc3721909522@nixpkgs.nixlore.dev>
References: <548713@nixpkgs.nixlore.dev> <548713.rc3721909522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713#discussion_r3723345178
X-GitHub-Login: h7x4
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

We could probably clear out all (if any) instances of this in nixpkgs, but this seems to be widely used outside nixpkgs as well. This estimation suggests about 1.6K instances: https://github.com/search?type=code&q=-repo%3Anixos%2Fnixpkgs+lang%3Anix+-is%3Afork+makeSetupHook, and there's likely more outside github and in private repos. While most of these are probably either not using `substitutions` at all, or only substituting via `substitutions`, I don't want to assume this is the case everywhere.

How about deprecating the behaviour and throwing warnings when used, and then dropping it after one release cycle?
