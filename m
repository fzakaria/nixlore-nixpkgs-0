From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Wed, 21 Oct 2026 00:26:18 +0000
Message-ID: <576379.rc4331758790@nixpkgs.nixlore.dev>
In-Reply-To: <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4331758790
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -469,12 +470,80 @@ lib.extendMkDerivation {
> [...]
> 
> +          # Any of enabledTest* is an empty list (internal)
> +          ${
> +            if
> +              # `enabledTestPaths` is the most common,
> +              # and then `enabledTests`,
> +              # `enabledTestMarks` being the least common.
> +              finalAttrs.enabledTestPaths or null == [ ]

Mentioned this on previous review, but I don't think it was understood. This hot path should be using code like:
```nix
finalAttrs ? enabledTestParhs && finalAttrs.enabledTestPaths == []
```
Since it's relatively uncommon for these attributes to be set, this version can exit early even they're not set, and doesn't have to allocate `[ ]` for a comparison.
