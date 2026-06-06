From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balatro: rename conflicting src attribute
Date: Sat, 06 Jun 2026 14:01:02 +0000
Message-ID: <528116.rc3367471626@nixpkgs.nixlore.dev>
In-Reply-To: <528116.patch.d4fb7e627b18@nixpkgs.nixlore.dev>
References: <528116@nixpkgs.nixlore.dev> <528116.patch.d4fb7e627b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528116#discussion_r3367471626
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
> @@ -20,11 +20,11 @@ stdenv.mkDerivation (finalAttrs: {
>    version = "1.0.1o";
>  
>    src =

```nix
  src =
    let
      finalSrc =
        if args ? src then
          lib.warn "balatro: the 'src' argument is deprecated, please use 'overrideSrc' instead." args.src
        else
          overrideSrc;
    in
    if finalSrc != null then
      finalSrc
```
