From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Thu, 18 Dec 2025 21:28:14 +0000
Message-ID: <451424.rc2632698959@nixpkgs.nixlore.dev>
In-Reply-To: <451424.patch.e6fd1262842e@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev> <451424.patch.e6fd1262842e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#discussion_r2632698959
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-info.nix b/pkgs/top-level/packages-info.nix
> @@ -0,0 +1,47 @@
> [...]
> +          [
> +            {
> +              name = lib.showAttrPath path;
> +              value = {
> +                ${if value ? "meta" then "meta" else null} = value.meta;
> +                ${if value ? "name" then "name" else null} = value.name;
> +                ${if value ? "outputName" then "outputName" else null} = value.outputName;
> +                ${if value ? "outputs" then "outputs" else null} = value.outputs;

I looked at a diff of before and after and I see this:
```
<       "outputs": {
<         "doc": null,
<         "out": null
<       },
---
>       "outputs": [
>         "out",
>         "doc"
>       ],
```
Now, I wonder... do we actually need `outputs` in this list? If yes, the changed format could be a problem. If no - we could remove it. In any case it makes for a huge diff, that is harder to look at in more detail, so we should do something about it (I guess that means it should stay the same as before...).
