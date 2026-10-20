From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Tue, 20 Oct 2026 19:02:00 +0000
Message-ID: <576379.rc4329046339@nixpkgs.nixlore.dev>
In-Reply-To: <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4329046339
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -468,12 +470,80 @@ lib.extendMkDerivation {
> [...]
> +              ++
> +                # Cold path, use more compact expression.
> +                concatMapStrings
> +                  (
> +                    n:
> +                    let
> +                      pos = if attrs.${n} or null != [ ] then unsafeGetAttrPos n attrs else null;
> +                      posString = if pos != null then " at ${pos.file}:${toString pos.line}" else "";

Nit: I should've spotted this earlier, but for consistency we can use `optionalString` in cold/error paths:

```suggestion
                      posString = optionalString (pos != null) " at ${pos.file}:${toString pos.line}";
```
