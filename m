From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dependency-track: 4.14.1 -> 4.14.2; include patch for node 22 support
Date: Thu, 09 Jul 2026 23:27:52 +0000
Message-ID: <539270.rc3555436209@nixpkgs.nixlore.dev>
In-Reply-To: <539270.patch.06177fed6ffd@nixpkgs.nixlore.dev>
References: <539270@nixpkgs.nixlore.dev> <539270.patch.06177fed6ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539270#discussion_r3555436209
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dependency-track/package.nix b/pkgs/by-name/de/dependency-track/package.nix
> @@ -13,28 +13,32 @@
> [...]
>        mkdir $out
>        cp -R ./dist $out/
>      '';
>  
> -    npmDepsHash = "sha256-CW9LOur8N3obrOeHgYFH2OO/vg8XihUspuXS5Zrix8I=";
> +    patches = [
> +      (fetchpatch2 {
> +        url = "https://github.com/DependencyTrack/frontend/pull/1575.patch";

```suggestion
        url = "https://github.com/DependencyTrack/frontend/pull/1575.patch?full_index=1";
```
or use `fetchpatch`.
See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches
