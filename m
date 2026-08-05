From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] makeSetupHook: support `__structuredAttrs`
Date: Wed, 05 Aug 2026 15:35:12 +0000
Message-ID: <548713.rc3721909522@nixpkgs.nixlore.dev>
In-Reply-To: <548713.patch.49ca43ff4b06@nixpkgs.nixlore.dev>
References: <548713@nixpkgs.nixlore.dev> <548713.patch.49ca43ff4b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713#discussion_r3721909522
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

Are we even aware of Nixpkgs usages that rely upon environment variables in addition to explicit `substitutions`? I suspect there aren't any of these, and it wouldn't be that hard to iterate all `makeSetupHook` usages and check. This will allow us to simplify the code of `makeSetupHook`.
