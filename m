From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] simplyplural-cli: init at 0.1.1
Date: Tue, 07 Apr 2026 14:56:29 +0000
Message-ID: <499520.rc3045887563@nixpkgs.nixlore.dev>
In-Reply-To: <499520.rc3040380830@nixpkgs.nixlore.dev>
References: <499520@nixpkgs.nixlore.dev> <499520.rc3040380830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499520#discussion_r3045887563
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplyplural-cli/package.nix b/pkgs/by-name/si/simplyplural-cli/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +python3Packages.buildPythonApplication {
> +  pname = "simplyplural-cli";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "SiteRelEnby";
> +    repo = "simplyplural-cli";
> +    rev = "v0.1.1";

No, don't use `rec`, use the `finalAttrs` pattern. Here's the reason:

The `finalAttrs` pattern will let you remove the `rec` keyword ([see its implementation in Nix](https://github.com/NixOS/nix/blob/2d1d81114d72ace89ce08cd3bc93f4eb27a2975d/src/libexpr/nixexpr.cc#L121)).

Why is this pattern preferred to `rec` ?

Let's take this simple code example:

```nix
mkDerivation rec {
   foo = 1;
   bar = foo + 1;
}
```

And then `.overrideAttrs(old: { foo = 2; })`, you'll get `{ foo = 2; bar = 2; }` while with `finalAttrs` pattern, it would work correctly because it's a real fixed point.

Let me share a couple of useful links regarding the `finalAttrs` pattern:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent examples of implementations: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aclosed+finalAttrs+pattern+

Feel free to reach out if you need some assistance.
