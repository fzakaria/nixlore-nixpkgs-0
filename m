From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: clean up 'meta = with' pattern
Date: Mon, 15 Sep 2025 13:20:08 +0000
Message-ID: <443046.rc2348976677@nixpkgs.nixlore.dev>
In-Reply-To: <443046@nixpkgs.nixlore.dev>
References: <443046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443046#discussion_r2348976677
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -121,7 +121,7 @@ let
>      // {
>        meta = {
>          description = "NixOS system tarball for ${system} - ${stdenv.hostPlatform.linux-kernel.name}";
> -        maintainers = map (x: lib.maintainers.${x}) maintainers;

@wolfgangwalther we'll probably need to tighten the pattern to match on `meta = with lib; ` only. FYI

Another example of a problematic pattern would be:

```
{
pkgs,
... # no lib argument!
}:
... {
  meta = with pkgs.lib; {
    ...
  };
}
```

I've seen it a few times in the tree.
