From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] makeSetupHook: support `__structuredAttrs`
Date: Wed, 05 Aug 2026 15:38:26 +0000
Message-ID: <548713.rc3721932756@nixpkgs.nixlore.dev>
In-Reply-To: <548713.patch.49ca43ff4b06@nixpkgs.nixlore.dev>
References: <548713@nixpkgs.nixlore.dev> <548713.patch.49ca43ff4b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713#discussion_r3721932756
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

Depending on the resolution of the previous review comment, I'd recommend reverting this to the previous bullet list.
